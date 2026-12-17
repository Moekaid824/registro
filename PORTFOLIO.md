# Registro portfolio demo

This personal deployment preserves the [Registro team project](https://github.com/resgistro-team/registro) and its commit history. Credit it as a team project. Use fictional events and test accounts. The assistant and MCP service are excluded. No AI provider credentials are needed.

## Setup

1. Use a new Supabase project under your own Free organization. Keep email confirmation enabled. Save the generated database password in a password manager. Leave the database empty. First startup creates the schema and 10 sample events. Startup refuses a pre-existing Registro schema without the portfolio marker.
2. In the Render Dashboard, select New → Blueprint, connect your own fork and choose main and render.yaml. Use registro-events for the name. Verify one free Docker web service and no paid resources.
3. Enter the three values below in Render only. Avoid quotes, leading spaces and trailing spaces. Never paste the password or database URI into chat, source files or screenshots.

| Render field | Supabase source |
| --- | --- |
| SUPABASE_URL | Project URL in Connect, such as https://PROJECTREF.supabase.co |
| SUPABASE_PUBLISHABLE_KEY | Settings → API Keys → Publishable key, beginning with sb_publishable_. Never use a secret or service_role key. |
| DATABASE_URL | Connect → Transaction pooler → URI. Use the shared pooler host ending in .pooler.supabase.com and port 6543. Replace [YOUR-PASSWORD] including brackets with the database password, URL-encoding special characters in the password only. |

4. Deploy Blueprint. The URL and publishable key are compiled into the browser app. The database connection is used only by Python at runtime. If you change the two public settings, rebuild the image.
5. Copy the actual HTTPS address assigned by Render. In Supabase → Authentication → URL Configuration, set Site URL to that address. Add the same address followed by /auth/confirm to Redirect URLs. Save both. Use no trailing slash after confirm.
6. Test in a private window. Visit /gateway/api/health for a status of ok. Check the homepage, filter by category, open an event and create a test account using an email address you control. Confirm the email in the same browser. Register, check My Events and cancel. Test creating and publishing a fictional event in Hosting.
7. Render can spin down idle services. A restart adds another set of sample events only when no upcoming published events remain. Existing data is kept. All visitors share the same demo event list. Only publish fictional data. The Free instance hours are shared with your other Render services.

## Troubleshooting

- If the repository is missing, grant the Render GitHub App access to just the personal fork.
- For database setup errors, verify the pooler URI, password encoding, project reference and that the project is active. Use a fresh project instead of dropping existing tables.
- If a confirmation email points to localhost, update both URL settings, then request a new email.
- The original README describes the team deployment. This fork uses a single Render URL for the frontend and /gateway/api for Flask, with a separate Supabase project. No edits to the team's Vercel services are required.
