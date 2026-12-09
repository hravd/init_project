import Link from "next/link";
import { samplePages } from "@/mocks/sample";

export default function HomePage() {
  return (
    <section className="panel">
      <h1>شروع پروتوتایپ</h1>
      <p className="muted">
        صفحات نمونه را بسازید، فیلدها را ببندید، تأیید کارفرما را ثبت کنید، سپس
        ریپو را برای معماری و دیپلوی نهایی تحویل دهید.
      </p>
      <ul className="list">
        {samplePages.map((page) => (
          <li key={page.path}>
            <Link href={page.path}>{page.title}</Link>
            <span className="muted"> — {page.purpose}</span>
          </li>
        ))}
      </ul>
    </section>
  );
}
