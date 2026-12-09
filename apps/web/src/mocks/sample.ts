export type MockField = {
  id: string;
  name: string;
  label: string;
  type: "text" | "email" | "textarea" | "select";
  required: boolean;
  options?: string[];
};

export const samplePages = [
  {
    path: "/",
    title: "خانه پروتوتایپ",
    purpose: "نقطه ورود و فهرست صفحات نمونه",
  },
  {
    path: "/sample/contact",
    title: "نمونه تماس",
    purpose: "نمایش بستن فیلدها با mock محلی",
  },
] as const;

export const sampleContact = {
  title: "فرم تماس نمونه",
  description:
    "این صفحه فقط با mock محلی کار می‌کند. بک‌اند واقعی را تیم مهندسی بعد از تأیید می‌سازد.",
  fields: [
    {
      id: "fld_full_name",
      name: "full_name",
      label: "نام و نام خانوادگی",
      type: "text",
      required: true,
    },
    {
      id: "fld_email",
      name: "email",
      label: "ایمیل",
      type: "email",
      required: true,
    },
    {
      id: "fld_topic",
      name: "topic",
      label: "موضوع",
      type: "select",
      required: true,
      options: ["عمومی", "پشتیبانی", "همکاری"],
    },
    {
      id: "fld_message",
      name: "message",
      label: "پیام",
      type: "textarea",
      required: true,
    },
  ] satisfies MockField[],
};
