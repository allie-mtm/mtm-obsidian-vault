<%*
const folder = "00 - Daily";
const base = tp.date.now("YYYY-MM-DD");
let name = base;
let i = 1;
while (app.vault.getAbstractFileByPath(`${folder}/${name}.md`)) {
  name = `${base} ${i}`;
  i++;
}
await tp.file.move(`${folder}/${name}`);
%>
---
tags: [inbox]
---

## <% tp.date.now("YYYY-MM-DD HH:mm") %>


----
