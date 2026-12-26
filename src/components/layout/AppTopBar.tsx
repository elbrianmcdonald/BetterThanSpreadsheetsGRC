"use client";

/**
 * Application Top Bar
 *
 * 56px white bar with a hairline bottom border.
 * Left: breadcrumb trail. Right: notifications, email (mono), Sign Out.
 */

import { useSession } from "next-auth/react";
import { SignOutButton } from "@/components/auth/SignOutButton";
import { AppBreadcrumb, type BreadcrumbItem } from "./AppBreadcrumb";
import { NotificationBell } from "./NotificationBell";

interface AppTopBarProps {
  breadcrumbs?: BreadcrumbItem[];
}

export function AppTopBar({ breadcrumbs = [] }: AppTopBarProps) {
  const { data: session } = useSession();

  return (
    <header className="sticky top-0 z-20 flex h-14 items-center border-b border-border bg-card px-7">
      {/* Left: breadcrumbs */}
      <AppBreadcrumb items={breadcrumbs} />

      {/* Right side actions */}
      <div className="ml-auto flex items-center gap-4">
        {session?.user && <NotificationBell />}

        {session?.user && (
          <div className="flex items-center gap-4">
            <span className="hidden font-mono text-[12.5px] tracking-[-0.01em] text-muted-foreground sm:inline">
              {session.user.email}
            </span>
            <SignOutButton />
          </div>
        )}
      </div>
    </header>
  );
}
