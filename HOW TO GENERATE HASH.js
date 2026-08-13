//Open your browser console (F12 -> Console) and run this snippet to generate the exact hash:

const scriptContent = `const textarea = document.getElementById('template_widgets_js');
if (textarea) {
  const rawContent = textarea.value || textarea.textContent;
  const match = rawContent.match(/_WidgetManager\._SetDataContext\(([\s\S]*?)\);/);
  if (match && match[1]) {
    try {
      let cleanJS = match[1]
        .replace(/\\x3d/g, '=')
        .replace(/\\x3c/g, '<')
        .replace(/\\x3e/g, '>')
        .replace(/\\x22/g, '"')
        .replace(/\\x27/g, "'");
      const dataContext = (new Function('return ' + cleanJS))();
      const bloggerData = {};
      dataContext.forEach(item => { bloggerData[item.name] = item.data; });
      if (typeof AMP !== 'undefined' && AMP.setState) {
        AMP.setState({ blogger: bloggerData });
      }
    } catch (e) {}
  }
}`;

async function computeSha384(text) {
  const encoder = new TextEncoder();
  const data = encoder.encode(text);
  const hashBuffer = await crypto.subtle.digest("SHA-384", data);
  const hashArray = Array.from(new Uint8Array(hashBuffer));
  const base64 = btoa(String.fromCharCode.apply(null, hashArray));
  // Convert standard Base64 to URL-safe Base64 as required by AMP
  const urlSafeBase64 = base64
    .replace(/\+/g, "-")
    .replace(/\//g, "_")
    .replace(/=+$/, "");
  console.log("Your meta tag:");
  console.log(
    `<meta name="amp-script-src" content="sha384-${urlSafeBase64}"/>`,
  );
}

computeSha384(scriptContent);
