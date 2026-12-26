"use client";

import { useState, type ReactNode } from "react";
import { CalendarClock, Loader2 } from "lucide-react";
import { toast } from "sonner";
import { AppLayout, PageHeader } from "@/components/layout";
import { Button } from "@/components/ui/button";
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from "@/components/ui/card";
import { Input } from "@/components/ui/input";
import { Label } from "@/components/ui/label";
import {
  Table,
  TableBody,
  TableCell,
  TableHead,
  TableHeader,
  TableRow,
} from "@/components/ui/table";
import { DEFAULT_SLA_SETTINGS, type SlaSettings } from "@/lib/sla-settings";
import { api } from "@/trpc/react";

type Severity = { label: string; matrixDays: number };

export function DueDatesClient() {
  const settings = api.slaSettings.get.useQuery(undefined, { refetchOnWindowFocus: false });
  const severities = api.slaSettings.severities.useQuery(undefined, {
    refetchOnWindowFocus: false,
  });

  return (
    <AppLayout breadcrumbs={[{ label: "Administration" }, { label: "SLAs & Due Dates" }]}>
      <div className="container mx-auto max-w-4xl space-y-6 py-6">
        <PageHeader
          eyebrow="ADMINISTRATION"
          title="SLAs & Due Dates"
          icon={<CalendarClock />}
          description="How long people get to finish work in this company. A change applies to new due dates; dates already set stay as they are."
        />
        {settings.data && severities.data ? (
          <DueDatesForm initial={settings.data} severities={severities.data} />
        ) : settings.error || severities.error ? (
          <p className="text-sm text-destructive">The settings could not be loaded.</p>
        ) : (
          <Loader2 className="mx-auto h-6 w-6 animate-spin text-muted-foreground" />
        )}
      </div>
    </AppLayout>
  );
}

function NumberInput({
  value,
  onChange,
  max = 365,
  ...props
}: {
  /** NaN while the box is empty. */
  value: number | undefined;
  onChange: (value: number) => void;
  max?: number;
} & Omit<React.ComponentProps<typeof Input>, "value" | "onChange" | "max">) {
  return (
    <Input
      type="number"
      min={1}
      max={max}
      step={1}
      className="w-28"
      value={value === undefined || Number.isNaN(value) ? "" : value}
      onChange={(e) => onChange(e.target.valueAsNumber)}
      {...props}
    />
  );
}

function Field({ id, label, unit, children }: { id: string; label: string; unit: string; children: ReactNode }) {
  return (
    <div className="flex items-center justify-between gap-4">
      <Label htmlFor={id} className="font-normal">
        {label}
      </Label>
      <div className="flex items-center gap-2">
        {children}
        <span className="w-14 text-sm text-muted-foreground">{unit}</span>
      </div>
    </div>
  );
}

function DueDatesForm({ initial, severities }: { initial: SlaSettings; severities: Severity[] }) {
  const [form, setForm] = useState(initial);
  const utils = api.useUtils();
  const update = api.slaSettings.update.useMutation({
    onSuccess: (saved) => {
      utils.slaSettings.get.setData(undefined, saved);
      void utils.risk.getTreatmentSla.invalidate();
      setForm(saved);
      toast.success("Due dates saved");
    },
    onError: () => toast.error("The due dates could not be saved. Check the values and try again."),
  });

  const setSeverityDays = (key: "treatmentDays" | "findingDays", label: string, value: number) =>
    setForm((current) => {
      const days = { ...current[key] };
      if (Number.isNaN(value)) delete days[label.toLowerCase()];
      else days[label.toLowerCase()] = value;
      return { ...current, [key]: days };
    });

  const daysField = (
    key:
      | "riskAssessmentDays"
      | "returnedRiskDays"
      | "evidenceRequestDays"
      | "planEvidenceRequestDays"
      | "atRiskDays"
      | "assignmentWarningDays",
    label: string,
  ) => (
    <Field id={key} label={label} unit="days">
      <NumberInput
        id={key}
        required
        value={form[key]}
        onChange={(value) => setForm((current) => ({ ...current, [key]: value }))}
      />
    </Field>
  );

  const monthsFields = <K extends "reassessmentMonths" | "vendorReviewMonths">(
    key: K,
    levels: [string & keyof SlaSettings[K], string][],
  ) =>
    levels.map(([level, label]) => (
      <Field key={level} id={`${key}-${level}`} label={label} unit="months">
        <NumberInput
          id={`${key}-${level}`}
          required
          max={60}
          value={form[key][level] as number}
          onChange={(value) =>
            setForm((current) => ({ ...current, [key]: { ...current[key], [level]: value } }))
          }
        />
      </Field>
    ));

  return (
    <form
      className="space-y-6"
      onSubmit={(e) => {
        e.preventDefault();
        update.mutate(form);
      }}
    >
      <Card>
        <CardHeader>
          <CardTitle>SLA by severity</CardTitle>
          <CardDescription>
            Leave a treatment box empty to use the days set on the risk matrix (shown in grey). Leave
            a finding box empty to give findings of that severity no due date.
          </CardDescription>
        </CardHeader>
        <CardContent>
          <Table>
            <TableHeader>
              <TableRow>
                <TableHead>Severity</TableHead>
                <TableHead>Risk treatment (days)</TableHead>
                <TableHead>Finding (days)</TableHead>
              </TableRow>
            </TableHeader>
            <TableBody>
              {severities.map(({ label, matrixDays }) => (
                <TableRow key={label}>
                  <TableCell className="font-medium">{label}</TableCell>
                  <TableCell>
                    <NumberInput
                      aria-label={`${label} risk treatment days`}
                      placeholder={String(matrixDays)}
                      value={form.treatmentDays[label.toLowerCase()]}
                      onChange={(value) => setSeverityDays("treatmentDays", label, value)}
                    />
                  </TableCell>
                  <TableCell>
                    <NumberInput
                      aria-label={`${label} finding days`}
                      placeholder="None"
                      value={form.findingDays[label.toLowerCase()]}
                      onChange={(value) => setSeverityDays("findingDays", label, value)}
                    />
                  </TableCell>
                </TableRow>
              ))}
            </TableBody>
          </Table>
        </CardContent>
      </Card>

      <Card>
        <CardHeader>
          <CardTitle>Default due dates</CardTitle>
          <CardDescription>
            Used when nobody picks a date. People can still choose another one where the form asks.
          </CardDescription>
        </CardHeader>
        <CardContent className="space-y-3">
          {daysField("riskAssessmentDays", "Risk assessment or reassessment")}
          {daysField("returnedRiskDays", "Risk returned to the analyst by a reviewer")}
          {daysField("evidenceRequestDays", "Evidence request")}
          {daysField("planEvidenceRequestDays", "Evidence request from a compliance plan")}
        </CardContent>
      </Card>

      <div className="grid gap-6 md:grid-cols-2">
        <Card>
          <CardHeader>
            <CardTitle>Risk reassessment</CardTitle>
            <CardDescription>
              Time from approval until the next assessment, by the highest severity found.
            </CardDescription>
          </CardHeader>
          <CardContent className="space-y-3">
            {monthsFields("reassessmentMonths", [
              ["HIGH", "High"],
              ["MEDIUM", "Medium"],
              ["LOW", "Low"],
            ])}
          </CardContent>
        </Card>
        <Card>
          <CardHeader>
            <CardTitle>Vendor review</CardTitle>
            <CardDescription>
              Time until the next review, counted from when the vendor&apos;s tier is set.
            </CardDescription>
          </CardHeader>
          <CardContent className="space-y-3">
            {monthsFields("vendorReviewMonths", [
              ["CRITICAL", "Critical"],
              ["HIGH", "High"],
              ["MEDIUM", "Medium"],
              ["LOW", "Low"],
            ])}
          </CardContent>
        </Card>
      </div>

      <Card>
        <CardHeader>
          <CardTitle>Early warnings</CardTitle>
          <CardDescription>These apply to existing due dates as well.</CardDescription>
        </CardHeader>
        <CardContent className="space-y-3">
          {daysField("atRiskDays", "Treatments and findings show as At Risk before they are due")}
          {daysField("assignmentWarningDays", "Assignments appear under the bell before they are due")}
        </CardContent>
      </Card>

      <div className="flex justify-end gap-2">
        <Button
          type="button"
          variant="outline"
          onClick={() => setForm(DEFAULT_SLA_SETTINGS)}
          disabled={update.isPending}
        >
          Fill in defaults
        </Button>
        <Button type="submit" disabled={update.isPending}>
          {update.isPending ? "Saving..." : "Save"}
        </Button>
      </div>
    </form>
  );
}
