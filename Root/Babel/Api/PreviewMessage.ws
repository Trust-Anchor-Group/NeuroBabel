AuthenticateSession(Request,"QuickLoginUser");

PText:=(Posted??"").
	Replace("{","\\{").
	Replace("}","\\}").
	Replace("\\\\{","\\{").
	Replace("\\\\}","\\}").
	Replace("<","\\<").
	Replace(">","\\>").
	Replace("\\\\<","\\<").
	Replace("\\\\>","\\>");

Settings:=Create(Waher.Content.Markdown.MarkdownSettings);
Settings.AllowHtml:=false;
Settings.AllowInlineScript:=false;
Waher.Content.Markdown.MarkdownDocument.CreateAsync("BodyOnly: 1\r\nAllowScriptTag: false\r\n\r\n"+PText,Settings,[]).GenerateHTML()

