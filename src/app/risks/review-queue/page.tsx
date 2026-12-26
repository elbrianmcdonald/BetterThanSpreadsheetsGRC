import { RiskReviewQueueClient } from "./client";

export const dynamic = "force-dynamic";

export const metadata = {
  title: "Risk Review Queue | BetterThanSpreadsheetsGRC",
  description: "Risks waiting for approval",
};

export default function RiskReviewQueuePage() {
  return <RiskReviewQueueClient />;
}
