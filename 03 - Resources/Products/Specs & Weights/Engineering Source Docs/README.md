# Engineering Source Docs

Drop zone for spec sheets, weight data, drawings, material/gauge details, axle/suspension options, capacity tables, warranty terms, regional spec notes, and any recurring customer tech questions. Any file type (PDF, xlsx, docx, images, markdown). The AI department's fact-base refresh reads this folder and extracts facts with a source tag back to the file.

**Conventions (light):**
- Prefix with a date if you know it: `2026-10-22 Steel QF spec sheet.pdf`. Not required.
- Put `INTERNAL` in the filename for anything that must never be published (cost, margins, roadmap, in-review specs). It still gets used for internal accuracy checks, never for copy.
- If a document already lives in Google Drive, drop a note here with the link instead of copying the file.
- If a number is measured vs. calculated, say so in the filename or a note. Writers treat unlabeled weights as "source unclear."

Nothing here is edited by the department. Refresh: `cd ~/mtm-ai-dept && claude` → "refresh the fact base".
