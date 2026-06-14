import 'core.dart';
import 'html_components.dart';

/// Builds a complete Blogger theme document from head and body components.
///
/// Use [generate] to render the theme as a full XML string with the required
/// Blogger template declaration.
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

  /// Renders this theme to a full Blogger-compatible XML document.
  String generate() {
    var renderer = Renderer();
    return '<?xml version="1.0" encoding="UTF-8" ?>\n'
        '${renderer.render(this)}';
  }
}
