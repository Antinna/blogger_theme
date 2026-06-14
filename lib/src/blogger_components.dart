import 'core.dart';

class BSection({
  //somehow make it const
  required final String id,
  super.children,
  final String? className,
  final int? maxwidgets,
  final bool? showaddelement, //
  final String? growth,
  final bool? preferred, //
}) extends DomComponent {
  this
    : super(
        'b:section',
        attributes: {
          'id': id,
          'class': ?className,
          'maxwidgets': ?maxwidgets?.toString(),
          if (showaddelement != null)
            'showaddelement': showaddelement ? 'yes' : 'no',
          'growth': ?growth,
          'preferred': ?preferred?.toString(),
        },
      );
}

class const BWidgetSettings({super.children}) extends DomComponent {
  this : super('b:widget-settings');
}

class BWidgetSetting({
  required final String name,
  super.children,
}) // //somehow make it const
    extends DomComponent {
  this : super('b:widget-setting', attributes: {'name': name});
}

class BWidget({
  required final String id,
  required final String type, // TODO: type to be a Enum to give String
  final String? title,
  final bool? locked,
  final String? pageType,
  final String? mobile,
  final int? version,
  final bool? isVisible,
  super.children,
}) extends DomComponent {
  this
    : super(
        'b:widget',
        attributes: {
          'id': id,
          'type': type,
          'title': ?title,
          'locked': ?locked?.toString(),
          'pageType': ?pageType,
          'mobile': ?mobile,
          'version': ?version?.toString(),
          'visible': ?isVisible?.toString(),
        },
      );
}

// what if expr cond
class BIf({required final String cond, super.children}) extends DomComponent {
  this : super('b:if', attributes: {'cond': cond});
}

/// Seprate build box
class BElseIf({required final String cond}) extends DomComponent {
  this : super('b:elseif', attributes: {'cond': cond});

  @override
  Iterable<Component> build() => [];
}

class BElse() extends DomComponent {
  this : super('b:else');
  @override
  Iterable<Component> build() => [];
}

// remove it
class BArg({
  required final String name,
  final String? value,
  final String? exprValue,
}) extends DomComponent {
  this
    : super(
        'b:arg',
        attributes: {'name': name, 'value': ?value, 'expr:value': ?exprValue},
      );

  @override
  Iterable<Component> build() => [];
}

class BLoop({
  required final String values,
  required final String varName,
  final String? index,
  super.children,
}) extends DomComponent {
  this
    : super(
        'b:loop',
        attributes: {'values': values, 'var': varName, 'index': ?index},
      );
}

class const BData({required final String value}) extends DomComponent {
  this : super('data:$value');

  @override
  Iterable<Component> build() => []; // data tags are self-closing leaf nodes
}

class const BSkin(
  final String css, {
  final List<dynamic>? variables, // List of BVariable or BGroup
  final bool useStyleTag = false, // kept for future not in use
}) extends Component {
  @override
  Iterable<Component> build() {
    var sb = StringBuffer();
    if (variables != null && variables!.isNotEmpty) {
      sb.writeln("/*");
      sb.writeln(" * Variable definitions:");
      for (var v in variables!) {
        sb.writeln(v.toString());
      }
      sb.writeln(" */");
    }
    sb.write(css);

    var content = sb.toString();
    if (useStyleTag) {
      content = "<style type='text/css'>\n$content\n</style>";
    }

    return [
      XmlComment('prettier-ignore'),
      DomComponent('b:skin', children: [RawText('<![CDATA[\n$content\n]]>')]),
    ];
  }
}

class BInclude({
  required final String name,
  final String? data,
  final String? cond,
}) extends DomComponent {
  this
    : super(
        'b:include',
        attributes: {'name': name, 'data': ?data, 'cond': ?cond},
      );
}

class BIncludable({
  required final String id,
  final String? varName,
  super.children,
}) extends DomComponent {
  this : super('b:includable', attributes: {'id': id, 'var': ?varName});
}

class BAttr({
  final String? cond,
  required final String name,
  required final String value,
  final String? exprValue,
}) extends DomComponent {
  this
    : super(
        'b:attr',
        attributes: {
          'name': name,
          'value': value,
          'expr:value': ?exprValue,
          'cond': ?cond,
        },
      );
  @override
  Iterable<Component> build() => [];
}

class BClass({required final String name, required final String cond})
    extends DomComponent {
  this : super('b:class', attributes: {'name': name, 'cond': cond});

  @override
  Iterable<Component> build() => [];
}

class BTag({
  final String? name, //either nae or expr:name is required
  final Map<String, String>? attributesz,
  final String? cond,
  super.children,
}) extends DomComponent {
  this
    : super(
        'b:tag',
        attributes: {'name': ?name, ...?attributesz, 'cond': ?cond},
      );
}

class BEval({required final String expr}) extends DomComponent {
  this : super('b:eval', attributes: {'expr': expr});

  @override
  Iterable<Component> build() => [];
}

class BWith({
  required final String varName,
  required final String value,
  super.children,
}) extends DomComponent {
  this : super('b:with', attributes: {'var': varName, 'value': value});
}

class BSwitch({required final String varName, super.children})
    extends DomComponent {
  this : super('b:switch', attributes: {'var': varName});
}

class BCase({required final String value, super.children})
    extends DomComponent {
  this : super('b:case', attributes: {'value': value});
}

class const BDefault({super.children}) extends DomComponent {
  this : super('b:default');
}

class BMessage({required final String name, super.children})
    extends DomComponent {
  this : super('b:message', attributes: {'name': name});
}

class const BVariable({
  required final String name,
  required final String description,
  required final String type,
  required final String defaultValue,
  final String? value,
}) {
  @override
  String toString() {
    return " <Variable name=\"$name\" description=\"$description\" type=\"$type\" default=\"$defaultValue\"${value != null ? " value=\"$value\"" : ""}/>";
  }
}

class const BGroup({
  required final String description,
  final String? selector,
  required final List<BVariable> variables,
}) {
  @override
  String toString() {
    var sb = StringBuffer();
    sb.writeln(
      " <Group description=\"$description\"${selector != null ? " selector=\"$selector\"" : ""}>",
    );
    for (var v in variables) {
      sb.writeln(v.toString());
    }
    sb.write(" </Group>");
    return sb.toString();
  }
}

class const BComment({super.children}) extends DomComponent {
  this : super('b:comment');
}

class const XmlComment(final String text) extends Component {
  @override
  Iterable<Component> build() => [RawText('<!-- $text -->')];
}

class const BTemplateSkin(final String css) extends Component {
  @override
  Iterable<Component> build() => [
    XmlComment('prettier-ignore'),
    DomComponent(
      'b:template-skin',
      children: [RawText('<![CDATA[\n$css\n]]>')],
    ),
  ];
}

class BTemplateScript({
  required final String name,
  required final String version,
  final bool? async,
}) extends DomComponent {
  this
    : super(
        'b:template-script',
        attributes: {
          'name': name,
          'version': version,
          'async': ?async?.toString(),
        },
      );

  @override
  Iterable<Component> build() => [];
}

class BParam({final String? value, final String? exprValue})
    extends DomComponent {
  this
    : super('b:param', attributes: {'value': ?value, 'expr:value': ?exprValue});

  @override
  Iterable<Component> build() => [];
}

class BDefaultMarkup({required final String type, super.children})
    extends DomComponent {
  this : super('b:defaultmarkup', attributes: {'type': type});
}

class const BDefaultMarkups({super.children}) extends DomComponent {
  this : super('b:defaultmarkups');
}
