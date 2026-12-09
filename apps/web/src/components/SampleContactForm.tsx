"use client";

import { FormEvent, useState } from "react";
import type { MockField } from "@/mocks/sample";

type Props = {
  fields: MockField[];
};

export function SampleContactForm({ fields }: Props) {
  const [submitted, setSubmitted] = useState(false);

  function onSubmit(event: FormEvent<HTMLFormElement>) {
    event.preventDefault();
    setSubmitted(true);
  }

  return (
    <form className="field-grid" onSubmit={onSubmit}>
      {fields.map((field) => (
        <label key={field.id}>
          <span>
            {field.label}
            {field.required ? " *" : ""}
          </span>
          {field.type === "textarea" ? (
            <textarea name={field.name} required={field.required} rows={4} />
          ) : field.type === "select" ? (
            <select name={field.name} required={field.required} defaultValue="">
              <option value="" disabled>
                انتخاب کنید
              </option>
              {(field.options ?? []).map((option) => (
                <option key={option} value={option}>
                  {option}
                </option>
              ))}
            </select>
          ) : (
            <input
              type={field.type}
              name={field.name}
              required={field.required}
            />
          )}
        </label>
      ))}
      <button type="submit">ارسال نمونه (mock)</button>
      {submitted ? (
        <p className="muted">
          ارسال فقط در UI ثبت شد. هیچ API واقعی فراخوانی نشده است.
        </p>
      ) : null}
    </form>
  );
}
