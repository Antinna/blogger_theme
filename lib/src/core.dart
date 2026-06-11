/// The base contract for all declarative rendering tree nodes.
abstract class Component {
  const Component();

  /// Composes and returns an iterable collection of child elements.
  Iterable<Component> build();
}

/// Represents plain text nodes with optional native XML layout entity sanitization.
class Text extends Component {
  final String value;
  final bool escape;
  const Text(this.value, {this.escape = true});

  @override
  Iterable<Component> build() => [];
}

/// Explicit text node that bypasses the XML-escaping layer to output raw string assets.
class RawText extends Text {
  const RawText(super.value) : super(escape: false);
}

/// Standard markup element container mapped to specific tag names, properties, and nested children.
class DomComponent extends Component {
  final String tag;
  final Map<String, String>? attributes;
  final Iterable<Component>? children;

  const DomComponent(this.tag, {this.attributes, this.children});

  @override
  Iterable<Component> build() => children ?? [];
}

/// Sanitizes basic markup elements and strips unsafe XML 1.0 control sequences.
String _escapeXml(String text) {
  var sb = StringBuffer();
  for (var i = 0; i < text.length; i++) {
    var char = text[i];
    var code = char.codeUnitAt(0);

    // Escape basic XML characters
    if (char == '&') {
      sb.write('&amp;');
    } else if (char == '<') {
      sb.write('&lt;');
    } else if (char == '>') {
      sb.write('&gt;');
    } else if (char == '"') {
      sb.write('&quot;');
    } else if (char == "'") {
      sb.write('&apos;');
    }
    // XML 1.0 restricted control characters (0x00 to 0x1F except 0x09, 0x0A, 0x0D)
    else if ((code >= 0x00 && code <= 0x08) ||
        (code >= 0x0B && code <= 0x0C) ||
        (code >= 0x0E && code <= 0x1F)) {
      // Replace with a space or just skip. For JS, replacing with space is safer.
      sb.write(' ');
    }
    // Handle non-printable or potentially problematic characters by hex encoding if needed
    // but for now, the above covers the critical XML requirements.
    else {
      sb.write(char);
    }
  }
  return sb.toString();
}

/// Orchestrates depth-first tree traversal compilation to emit clean string payloads.
class Renderer {
  const Renderer();

  /// Compiles a target root node configuration tree straight into valid XML syntax strings.
  String render(Component component) {
    var sb = StringBuffer();
    _renderComponent(component, sb);
    return sb.toString();
  }

  void _renderComponent(Component component, StringBuffer sb) {
    if (component is Text) {
      sb.write(
        component.escape ? _escapeXml(component.value) : component.value,
      );
    } else if (component is DomComponent) {
      sb.write('<${component.tag}');
      if (component.attributes != null) {
        for (var entry in component.attributes!.entries) {
          sb.write(' ${entry.key}="${_escapeXml(entry.value)}"');
        }
      }

      var children = component.build();
      if (children.isEmpty) {
        sb.write('/>');
      } else {
        sb.write('>');
        for (var child in children) {
          _renderComponent(child, sb);
        }
        sb.write('</${component.tag}>');
      }
    } else {
      for (var child in component.build()) {
        _renderComponent(child, sb);
      }
    }
  }
}
