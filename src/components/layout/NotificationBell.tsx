"use client";

import { useState } from "react";
import Link from "next/link";
import { useSession } from "next-auth/react";
import { differenceInCalendarDays, format } from "date-fns";
import { Bell } from "lucide-react";
import { Button } from "@/components/ui/button";
import { Popover, PopoverContent, PopoverTrigger } from "@/components/ui/popover";
import { cn } from "@/lib/utils";
import { api } from "@/trpc/react";

/** Shared by the bell and the sidebar, which show the same data. */
export function useNotifications() {
  const { status } = useSession();
  return api.notification.list.useQuery(undefined, {
    enabled: status === "authenticated",
    refetchInterval: 60_000,
  });
}

export const countLabel = (count: number) => (count > 99 ? "99+" : String(count));

function dueLabel(dueDate: Date) {
  const days = differenceInCalendarDays(dueDate, new Date());
  if (dueDate < new Date()) return days === 0 ? "Overdue" : `${-days}d overdue`;
  if (days === 0) return "Due today";
  if (days === 1) return "Due tomorrow";
  return `Due ${format(dueDate, "EEE, MMM d")}`;
}

export function NotificationBell() {
  const [open, setOpen] = useState(false);
  const { data, isError } = useNotifications();
  const items = data?.items ?? [];

  return (
    <Popover open={open} onOpenChange={setOpen}>
      <PopoverTrigger asChild>
        <Button
          variant="ghost"
          size="icon-sm"
          aria-label={items.length > 0 ? `Notifications (${items.length})` : "Notifications"}
          className="relative text-muted-foreground/70 hover:text-foreground"
        >
          <Bell className="h-[17px] w-[17px]" />
          {items.length > 0 && (
            <span className="absolute -right-1 -top-1 grid h-4 min-w-4 place-items-center rounded-full bg-destructive px-1 text-[10px] font-bold leading-none text-white tabular-nums">
              {countLabel(items.length)}
            </span>
          )}
        </Button>
      </PopoverTrigger>
      <PopoverContent align="end" className="w-[360px] max-w-[calc(100vw-2rem)] p-0">
        <p className="border-b border-border px-4 py-3 text-sm font-semibold">Notifications</p>
        {items.length === 0 ? (
          <p className="px-4 py-8 text-center text-[13px] text-muted-foreground">
            {isError
              ? "Couldn't load notifications."
              : data
                ? "Nothing needs your attention."
                : "Loading…"}
          </p>
        ) : (
          <ul className="max-h-[60vh] overflow-y-auto">
            {items.map((item) => (
              <li key={item.id} className="border-b border-border last:border-b-0">
                <Link
                  href={item.href}
                  onClick={() => setOpen(false)}
                  className="block px-4 py-2.5 hover:bg-secondary"
                >
                  <span className="block truncate text-[13px] font-medium text-foreground">
                    {item.title}
                  </span>
                  <span className="mt-0.5 flex justify-between gap-3 text-[11.5px] text-muted-foreground">
                    <span>{item.kind}</span>
                    {item.dueDate && (
                      <span className={cn(item.dueDate < new Date() && "font-semibold text-destructive")}>
                        {dueLabel(item.dueDate)}
                      </span>
                    )}
                  </span>
                </Link>
              </li>
            ))}
          </ul>
        )}
        <Link
          href="/assignments/my-assignments"
          onClick={() => setOpen(false)}
          className="block border-t border-border px-4 py-2.5 text-center text-[13px] font-medium text-primary hover:bg-secondary"
        >
          All my assignments
        </Link>
      </PopoverContent>
    </Popover>
  );
}
