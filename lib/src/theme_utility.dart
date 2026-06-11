import 'core.dart';
import 'html_components.dart';

/// The root orchestration shell for compiling a Blogger XML Theme template file.
///
/// This class holds document configuration structures and transforms them
/// directly into valid, compliant standalone XML strings.
class BloggerTheme extends Component {
  final Iterable<Component> head;
  final Iterable<Component> body;
  final Map<String, String>? attributes;

  const BloggerTheme({required this.head, required this.body, this.attributes});

  @override
  Iterable<Component> build() {
    return [
      Html(
        attributes: attributes,
        children: [
          Head(children: head),
          Body(children: body),
        ],
      ),
    ];
  }

  /// Compiles the declarative component configurations down into a finished production XML payload.
  String generate() {
    var renderer = Renderer();
    return '<?xml version="1.0" encoding="UTF-8" ?>\n'
        '${renderer.render(this)}';
  }
}
