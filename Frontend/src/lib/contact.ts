export const CONTACT = {
  whatsapp: {
    number: "+923177219621",
    display: "+92 317 7219621",
    url: "https://wa.me/923177219621",
  },
  email: {
    address: "aimobileaccessories@gmail.com",
    mailto: "mailto:aimobileaccessories@gmail.com",
  },
  location: {
    label: "View on Google Maps",
    url: "https://maps.google.com",
  },
  social: {
    facebook: "https://www.facebook.com/a.imobileaccessories",
    instagram: "https://www.instagram.com/invites/contact/?utm_source=ig_contact_invite&utm_medium=copy_link&utm_content=c3xugsz",
    tiktok: "https://www.tiktok.com/@a.imobileaccessories?_r=1&_t=ZS-9AFBJT504rm",
  },
} as const;

export function normalizeWhatsAppNumber(value?: string): string {
  const digits = (value || "").replace(/[^0-9]/g, "");
  return digits || CONTACT.whatsapp.number.replace(/[^0-9]/g, "");
}

export function getWhatsAppUrl(value?: string): string {
  return `https://wa.me/${normalizeWhatsAppNumber(value)}`;
}

export function formatWhatsAppDisplay(value?: string): string {
  const raw = (value || "").trim();
  if (!raw) return CONTACT.whatsapp.display;
  const digits = raw.replace(/[^0-9]/g, "");
  if (digits.startsWith("92") && digits.length === 12) {
    return `+92 ${digits.slice(2, 5)} ${digits.slice(5)}`;
  }
  if (digits.startsWith("0") && digits.length === 11) {
    return `+92 ${digits.slice(1, 4)} ${digits.slice(4)}`;
  }
  return raw;
}
