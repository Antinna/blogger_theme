import 'package:web/web.dart';

void main() {
  print('Hello from Blogger Dart Client!');

  var body = document.querySelector('body') as HTMLElement?;
  if (body == null) return;

  body.style.margin = '0';
  body.style.fontFamily = 'Arial, sans-serif';
  body.style.backgroundColor = '#f4f4f8';

  var container = document.createElement('div') as HTMLDivElement;
  container.style.maxWidth = '500px';
  container.style.margin = '40px auto';
  container.style.padding = '24px';
  container.style.borderRadius = '12px';
  container.style.boxShadow = '0 2px 10px rgba(0,0,0,0.12)';
  container.style.backgroundColor = '#ffffff';

  var title = document.createElement('h1') as HTMLHeadingElement;
  title.innerText = 'Interactive Blogger Demo';
  title.style.fontSize = '24px';
  title.style.marginBottom = '16px';
  container.appendChild(title);

  var description = document.createElement('p') as HTMLParagraphElement;
  description.innerText =
      'Enter your name and click the button to see an interactive welcome message.';
  description.style.marginBottom = '18px';
  container.appendChild(description);

  var input = document.createElement('input') as HTMLInputElement;
  input.type = 'text';
  input.placeholder = 'Your name';
  input.style.width = '100%';
  input.style.padding = '10px';
  input.style.fontSize = '16px';
  input.style.border = '1px solid #ccc';
  input.style.borderRadius = '8px';
  input.style.marginBottom = '12px';
  container.appendChild(input);

  var button = document.createElement('button') as HTMLButtonElement;
  button.innerText = 'Show greeting';
  button.style.padding = '12px 18px';
  button.style.fontSize = '16px';
  button.style.border = 'none';
  button.style.borderRadius = '8px';
  button.style.backgroundColor = '#2f80ed';
  button.style.color = '#ffffff';
  button.style.cursor = 'pointer';
  button.style.marginBottom = '20px';
  container.appendChild(button);

  var result = document.createElement('div') as HTMLDivElement;
  result.style.minHeight = '48px';
  result.style.padding = '12px';
  result.style.border = '1px dashed #d1d5db';
  result.style.borderRadius = '8px';
  result.style.backgroundColor = '#f9fafb';
  result.style.fontSize = '16px';
  result.style.color = '#111827';
  result.innerText = 'Your greeting will appear here.';
  container.appendChild(result);

  button.onClick.listen((_) {
    var name = input.value.trim();
    if (name.isEmpty) {
      result.innerText = 'Please enter your name to continue.';
      result.style.color = '#b91c1c';
      return;
    }
    result.innerText = 'Hello, $name! Welcome to the interactive Dart page.';
    result.style.color = '#0f172a';
  });

  body.appendChild(container);
}
