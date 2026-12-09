import type { Metadata } from "next";
import type { ReactNode } from "react";
import "./globals.css";

export const metadata: Metadata = {
  title: "Init Project Prototype",
  description: "Locked Next.js prototype template for client-approved UI handoff",
};

export default function RootLayout({ children }: { children: ReactNode }) {
  return (
    <html lang="fa" dir="rtl">
      <body>
        <header className="site-header">
          <div className="brand">Init Project</div>
          <p className="tagline">پروتوتایپ قفل‌شده برای تأیید کارفرما</p>
        </header>
        <main className="site-main">{children}</main>
      </body>
    </html>
  );
}
