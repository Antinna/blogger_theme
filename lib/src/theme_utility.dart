import 'core.dart';
import 'html_components.dart';

class const BloggerTheme({
  required final Iterable<Component> head,
  required final Iterable<Component> body,
  final Map<String, String>? attributes,
}) extends Component {
  @override
  Iterable<Component> build() {
    return [
      Html(
        attributesz: attributes,
        children: [
          Head(children: head),
          Body(children: body),
        ],
      ),
    ];
  }

  String generate() {
    var renderer = Renderer();
    return '<?xml version="1.0" encoding="UTF-8" ?>\n'
        '${renderer.render(this)}';
  }
}
