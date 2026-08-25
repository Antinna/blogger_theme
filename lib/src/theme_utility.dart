import '../blogger_theme.dart';

import 'framework/helpers/dom_render.dart' show Renderer;

/// Root component for a complete Blogger theme.
class BloggerTheme extends Component {
  final Iterable<Component> head;
  final Iterable<Component> body;
  final Iterable<Component> children;
  final Map<String, String>? attributes;

  const BloggerTheme({
    this.head = const [],
    this.body = const [],
    this.children = const [],
    this.attributes,
  });

  @override
  Iterable<Component> build() {
    assert(
      !children.any(_isDocumentRoot),
      'BloggerTheme children cannot contain <head> or <body>. '
      'Use the `head` and `body` parameters instead.',
    );

    assert(
      _contains(
        head,
        (component) =>
            component is BSkin ||
            (component is DomComponent && component.tag == 'b:skin'),
      ),
      'BloggerTheme head must contain a BSkin or b:skin.',
    );

    assert(
      _contains(
        body,
        (component) =>
            component is BSection ||
            (component is DomComponent && component.tag == 'b:section'),
      ),
      'BloggerTheme body must contain a BSection or b:section.',
    );

    return [
      html(attributes, [...children, ...head, ...body]),
    ];
  }

  /// Renders the complete Blogger XML document.
  String generate() {
    return '<?xml version="1.0" encoding="UTF-8" ?>\n'
        '<!DOCTYPE html>\n'
        '${Renderer().render(this)}';
  }
}

bool _contains(
  Iterable<Component> components,
  bool Function(Component) predicate,
) {
  for (final component in components) {
    if (_hasComponent(component, predicate)) {
      return true;
    }
  }

  return false;
}

bool _hasComponent(Component component, bool Function(Component) predicate) {
  if (predicate(component)) {
    return true;
  }

  for (final child in component.build()) {
    if (_hasComponent(child, predicate)) {
      return true;
    }
  }

  return false;
}

bool _isDocumentRoot(Component component) {
  return component is head ||
      component is body ||
      component is DomComponent &&
          (component.tag == 'head' || component.tag == 'body');
}
