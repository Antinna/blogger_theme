import 'core.dart';

/// Renders a native Blogger structural section container layout (`<b:section>`).
class BSection extends DomComponent {
  BSection({
    String? id,
    String? className,
    String? maxwidgets,
    String? showaddelement,
    Iterable<Component>? children,
  }) : super(
         'b:section',
         attributes: {
           'id': ?id,
           'class': ?className,
           'maxwidgets': ?maxwidgets,
           'showaddelement': ?showaddelement,
         },
         children: children,
       );
}

/// Renders a native layout widget gadget instance (`<b:widget>`).
class BWidget extends DomComponent {
  BWidget({
    required String id,
    required String type,
    String? title,
    bool? locked,
    Iterable<Component>? children,
  }) : super(
         'b:widget',
         attributes: {
           'id': id,
           'type': type,
           'title': ?title,
           if (locked != null) 'locked': locked ? 'yes' : 'no',
         },
         children: children,
       );
}

/// Evaluates conditional rendering execution paths inside layouts (`<b:if>`).
class BIf extends DomComponent {
  BIf({required String cond, Iterable<Component>? children})
    : super('b:if', attributes: {'cond': cond}, children: children);
}

/// Defines a fallback structural execution block when conditions fail (`<b:else/>`).
class BElse extends DomComponent {
  BElse() : super('b:else');

  @override
  Iterable<Component> build() => [];
}

/// Passes named argument parameters into macro layout structures (`<b:arg>`).
class BArg extends DomComponent {
  BArg({required String name, required String value})
    : super('b:arg', attributes: {'name': name, 'value': value});

  @override
  Iterable<Component> build() => [];
}

/// Iterates sequentially through collection structures inside target feeds (`<b:loop>`).
class BLoop extends DomComponent {
  BLoop({
    required String values,
    required String varName,
    Iterable<Component>? children,
  }) : super(
         'b:loop',
         attributes: {'values': values, 'var': varName},
         children: children,
       );
}

/// Emits explicit evaluation values onto target display elements (`<data:X/>`).
class BData extends DomComponent {
  BData({required String value}) : super('data:$value');

  @override
  Iterable<Component> build() => []; // data tags are self-closing leaf nodes
}

/// Renders a native skin definition container (`<b:skin>`).
/// Bundles default global structural styles inside CDATA sections (`<b:skin>`).
class BSkin extends Component {
  final String css;
  const BSkin(this.css);

  @override
  Iterable<Component> build() => [
    BComment('prettier-ignore'),
    DomComponent('b:skin', children: [RawText('<![CDATA[\n$css\n]]>')]),
  ];
}

/// Injects compiled includable code macro fragments natively (`<b:include>`).
class BInclude extends DomComponent {
  BInclude({required String name, String? data})
    : super('b:include', attributes: {'name': name, 'data': ?data});
}

/// Declares explicit operational macros or reusable components (`<b:includable>`).
class BIncludable extends DomComponent {
  BIncludable({required String id, var varName, Iterable<Component>? children})
    : super(
        'b:includable',
        attributes: {'id': id, 'var': ?varName},
        children: children,
      );
}

/// Dynamically modifies layout attribute properties on parent blocks (`<b:attr>`).
class BAttr extends DomComponent {
  BAttr({required String name, required String value})
    : super('b:attr', attributes: {'name': name, 'value': value});

  @override
  Iterable<Component> build() => [];
}

/// Injects structural class definitions conditionally into host elements (`<b:class>`).
class BClass extends DomComponent {
  BClass({required String name, required String cond})
    : super('b:class', attributes: {'name': name, 'cond': cond});

  @override
  Iterable<Component> build() => [];
}

/// Conditionally alters output tag wrapper properties dynamically (`<b:tag>`).
class BTag extends DomComponent {
  BTag({
    required String name,
    required String cond,
    Iterable<Component>? children,
  }) : super(
         'b:tag',
         attributes: {'name': name, 'cond': cond},
         children: children,
       );
}

/// Computes evaluation string results instantly inside target streams (`<b:eval>`).
class BEval extends DomComponent {
  BEval({required String expr}) : super('b:eval', attributes: {'expr': expr});

  @override
  Iterable<Component> build() => [];
}

/// Evaluates discrete switch state execution logic paths natively (`<b:switch>`).
class BSwitch extends DomComponent {
  BSwitch({required String varName, Iterable<Component>? children})
    : super('b:switch', attributes: {'var': varName}, children: children);
}

/// Represents target matching selection nodes inside switches (`<b:case>`).
class BCase extends DomComponent {
  BCase({required String value, Iterable<Component>? children})
    : super('b:case', attributes: {'value': value}, children: children);
}

/// Defines a standard default resolution path inside switch flows (`<b:default>`).
class BDefault extends DomComponent {
  BDefault({Iterable<Component>? children})
    : super('b:default', children: children);
}

/// Fetches localized language translation strings from template bundles (`<b:message>`)
class BMessage extends DomComponent {
  BMessage({required String name})
    : super('b:message', attributes: {'name': name});

  @override
  Iterable<Component> build() => [];
}

/// Appends valid structural XML comment blocks safely into target source code.
class BComment extends Component {
  final String text;
  const BComment(this.text);

  @override
  Iterable<Component> build() => [RawText('<!-- $text -->')];
}

/// Appends dashboard responsive template design override styles (`<b:template-skin>`).
class BTemplateSkin extends Component {
  final String css;
  const BTemplateSkin(this.css);

  @override
  Iterable<Component> build() => [
    BComment('prettier-ignore'),
    DomComponent(
      'b:template-skin',
      children: [RawText('<![CDATA[\n$css\n]]>')],
    ),
  ];
}
