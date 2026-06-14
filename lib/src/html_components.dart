import 'core.dart';

/// The root HTML element for a Blogger template.
///
/// Automatically merges the Blogger-required namespace and default template
/// attributes unless overridden by [attributesz].
class Html({final Map<String, String?>? attributesz, super.children})
    extends DomComponent {
  static const Map<String, String> _defaultAttributes = {
    // if they are not specified we will default to these values for better compatibility
    // with Blogger's template requirements shown below, but they can be overridden if needed
    'b:css': 'false',
    'b:defaultwidgetversion': '2',
    'b:layoutsversion': '3',
    'b:responsive': 'true',
    'expr:dir': 'data:blog.languageDirection',
    'expr:lang': 'data:blog.locale',
    // below are the standard XML namespaces for Blogger templates and they are fixed
    'xmlns': 'http://www.w3.org/1999/xhtml',
    'xmlns:b': 'http://www.google.com/2005/gml/b',
    'xmlns:data': 'http://www.google.com/2005/gml/data',
    'xmlns:expr': 'http://www.google.com/2005/gml/expr',
  };

  this : super('html', attributes: _mergeAttributes(attributesz));

  static Map<String, String> _mergeAttributes(
    Map<String, String?>? attributes,
  ) {
    final merged = <String, String>{};
    if (attributes != null) {
      for (final entry in attributes.entries) {
        if (entry.value != null) {
          merged[entry.key] = entry.value!;
        }
      }
    }
    for (final entry in _defaultAttributes.entries) {
      merged.putIfAbsent(entry.key, () => entry.value);
    }
    return merged;
  }
}

/// The document head element.
class const Head({super.children}) extends DomComponent {
  this : super('head');
}

/// The document body element.
class const Body({super.children}) extends DomComponent {
  this : super('body');
}

/// A title element within the document head.
class const Title({super.children}) extends DomComponent {
  this : super('title');
}

/// A metadata element that does not render children.
class const Meta({super.attributes}) extends DomComponent {
  this : super('meta');

  @override
  Iterable<Component> build() => [];
}

/// A link element that does not render children.
class const Link({super.attributes}) extends DomComponent {
  this : super('link');

  @override
  Iterable<Component> build() => [];
}

/// A base URL element that does not render children.
class const Base({super.attributes}) extends DomComponent {
  this : super('base');

  @override
  Iterable<Component> build() => [];
}

/// A generic div element.
class const Div({super.attributes, super.children}) extends DomComponent {
  this : super('div');
}

/// A form element.
class const Form({super.attributes, super.children}) extends DomComponent {
  this : super('form');
}

/// A details disclosure element.
class const Details({super.attributes, super.children}) extends DomComponent {
  this : super('details');
}

/// A summary element used inside [Details].
class const Summary({super.attributes, super.children}) extends DomComponent {
  this : super('summary');
}

/// A self-closing input element.
class const Input({super.attributes}) extends DomComponent {
  this : super('input');

  @override
  Iterable<Component> build() => [];
}

/// A button element.
class const Button({super.attributes, super.children}) extends DomComponent {
  this : super('button');
}

/// A self-closing image element.
class const Img({super.attributes}) extends DomComponent {
  this : super('img');

  @override
  Iterable<Component> build() => [];
}

/// A self-closing line break element.
class const Br() extends DomComponent {
  this : super('br');

  @override
  Iterable<Component> build() => [];
}

/// A self-closing horizontal rule element.
class const Hr() extends DomComponent {
  this : super('hr');

  @override
  Iterable<Component> build() => [];
}

/// A script element, supporting embedded text or a CDATA-wrapped script body.
class Script({
  final String? src,
  final bool? async,
  final String? type,
  final String? content,
  final bool? contentInCDATA,
  final Iterable<Component>? childrenz,
}) extends DomComponent {
  this
    : super(
        'script',
        attributes: {
          'src': ?src,
          'type': ?type,
          if (async != null) 'async': async.toString(),
        },
        children:
            childrenz ??
            (content != null
                ? [
                    if (contentInCDATA == true)
                      RawText('//<![CDATA[\n$content\n//]]>')
                    else
                      Text(content),
                  ]
                : null),
      );
}

/// Converts a plain attribute map into Blogger expression attributes.
Map<String, String> expr(Map<String, String> attributes) {
  return attributes.map((key, value) => MapEntry('expr:$key', value));
}

/// Helper methods for Blogger `expr:` and `data:` expression values.
class const Expr() {
  /// Creates a Blogger expression attribute for the given [key].
  static Map<String, String> attr(String key, String value) => {
    'expr:$key': value,
  };

  /// Returns a Blogger data reference for [value].
  static String get(String value) => 'data:$value';

  /// Creates a Blogger resizeImage expression.
  static String resizeImage(
    String imageUrl,
    int newSize, [
    String? ratio,
    String? crop,
  ]) {
    var args = [imageUrl, newSize.toString()];
    if (ratio != null) args.add('"$ratio"');
    if (crop != null) args.add('"$crop"');
    return 'resizeImage(${args.join(", ")})';
  }
}

/// Known Blogger data references for use inside `expr:` values.
class const Data() {
  // Global Blog Data
  static const String blogTitle = 'data:blog.title';
  static const String blogUrl = 'data:blog.url';
  static const String blogPageTitle = 'data:blog.pageTitle';
  static const String blogPageType = 'data:blog.pageType';
  static const String blogHomepageUrl = 'data:blog.homepageUrl';
  static const String blogEncoding = 'data:blog.encoding';
  static const String blogLanguageDirection = 'data:blog.languageDirection';

  // View Data
  static const String isHomepage = 'data:view.isHomepage';
  static const String isPost = 'data:view.isPost';
  static const String isPage = 'data:view.isPage';
  static const String isSearch = 'data:view.isSearch';
  static const String isArchive = 'data:view.isArchive';
  static const String isMultipleItems = 'data:view.isMultipleItems';
  static const String isSingleItem = 'data:view.isSingleItem';
  static const String isError = 'data:view.isError';

  // Widget specific helpers
  static String widget(String value) => 'data:$value';
}

/// Helper methods for building Blogger feed URLs.
class const Feeds() {
  /// Builds a feed URL for blog posts with optional query parameters.
  static String posts({
    int? maxResults,
    String? orderBy,
    String? alt,
    String? label,
  }) {
    var path = 'feeds/posts/default';
    if (label != null) path += '/-/$label';
    var params = <String>[];
    if (maxResults != null) params.add('max-results=$maxResults');
    if (orderBy != null) params.add('orderby=$orderBy');
    if (alt != null) params.add('alt=$alt');
    var query = params.isNotEmpty ? '?${params.join("&")}' : '';
    return '${Data.blogHomepageUrl}$path$query';
  }

  static String summary({int? maxResults, String? alt}) {
    var params = <String>[];
    if (maxResults != null) params.add('max-results=$maxResults');
    if (alt != null) params.add('alt=$alt');
    var query = params.isNotEmpty ? '?${params.join("&")}' : '';
    return '${Data.blogHomepageUrl}feeds/summary$query';
  }
}

/////
///
///
/// A span element.
class const Span({super.attributes, super.children}) extends DomComponent {
  this : super('span');
}

/// A semantic header section element.
class const Header({super.attributes, super.children}) extends DomComponent {
  this : super('header');
}

/// A semantic footer section element.
class const Footer({super.attributes, super.children}) extends DomComponent {
  this : super('footer');
}

/// A semantic main content section.
class const Main({super.attributes, super.children}) extends DomComponent {
  this : super('main');
}

/// A semantic navigation section.
class const Nav({super.attributes, super.children}) extends DomComponent {
  this : super('nav');
}

/// A generic section element.
class const Section({super.attributes, super.children}) extends DomComponent {
  this : super('section');
}

/// A semantic article section.
class const Article({super.attributes, super.children}) extends DomComponent {
  this : super('article');
}

/// A semantic aside section.
class const Aside({super.attributes, super.children}) extends DomComponent {
  this : super('aside');
}

/// A level 1 heading element.
class const H1({super.attributes, super.children}) extends DomComponent {
  this : super('h1');
}

/// A level 2 heading element.
class const H2({super.attributes, super.children}) extends DomComponent {
  this : super('h2');
}

/// A level 3 heading element.
class const H3({super.attributes, super.children}) extends DomComponent {
  this : super('h3');
}

/// A level 4 heading element.
class const H4({super.attributes, super.children}) extends DomComponent {
  this : super('h4');
}

/// A level 5 heading element.
class const H5({super.attributes, super.children}) extends DomComponent {
  this : super('h5');
}

/// A level 6 heading element.
class const H6({super.attributes, super.children}) extends DomComponent {
  this : super('h6');
}

/// A paragraph element.
class const P({super.attributes, super.children}) extends DomComponent {
  this : super('p');
}

/// An unordered list element.
class const Ul({super.attributes, super.children}) extends DomComponent {
  this : super('ul');
}

/// A list item element.
class const Li({super.attributes, super.children}) extends DomComponent {
  this : super('li');
}

/// An anchor element.
class const A({super.attributes, super.children}) extends DomComponent {
  this : super('a');
}

/// A label element.
class const Label({super.attributes, super.children}) extends DomComponent {
  this : super('label');
}

/// A select dropdown element.
class const Select({super.attributes, super.children}) extends DomComponent {
  this : super('select');
}

/// An option inside a select dropdown.
class const Option({super.attributes, super.children}) extends DomComponent {
  this : super('option');
}
