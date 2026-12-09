import { SampleContactForm } from "@/components/SampleContactForm";
import { sampleContact } from "@/mocks/sample";

export default function SampleContactPage() {
  return (
    <section className="panel">
      <h1>{sampleContact.title}</h1>
      <p className="muted">{sampleContact.description}</p>
      <SampleContactForm fields={sampleContact.fields} />
    </section>
  );
}
