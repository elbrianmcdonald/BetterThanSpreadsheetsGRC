import { createTRPCRouter, organizationProcedure } from "@/server/api/trpc";
import { getNotifications } from "@/server/services/notification.service";

export const notificationRouter = createTRPCRouter({
  /** Everything under the bell, and the number next to Review Queue. */
  list: organizationProcedure.query(({ ctx }) =>
    getNotifications(ctx.db, { ...ctx.session.user, organizationId: ctx.organizationId }),
  ),
});
