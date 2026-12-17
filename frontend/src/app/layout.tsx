import type { Metadata } from "next";
import { Bricolage_Grotesque, Instrument_Sans } from "next/font/google";


import { PageTransition } from "@/components/PageTransition";
import "./globals.css";

const display = Bricolage_Grotesque({
  variable: "--font-bricolage",
  subsets: ["latin"],
});

const body = Instrument_Sans({
  variable: "--font-instrument",
  subsets: ["latin"],
});

export const metadata: Metadata = {
  title: "Registro",
  description: "Everything happening. Find an event, register, and show up.",
};

export default function RootLayout({ children }: LayoutProps<"/">) {
  return (
    <html lang="en" className={`${display.variable} ${body.variable} h-full antialiased`}>
      <body className="flex min-h-full flex-col">
        <PageTransition />
        {children}
        <footer className="p-5 text-center text-sm text-muted">
          Portfolio demo · Sample events · Built by the{" "}
          <a className="underline" href="https://github.com/resgistro-team/registro">Registro team</a>
        </footer>
      </body>
    </html>
  );
}
