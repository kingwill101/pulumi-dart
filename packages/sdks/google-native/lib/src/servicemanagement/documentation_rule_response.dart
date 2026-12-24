// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A documentation rule provides information about individual API elements.
class const DocumentationRuleResponse({
  /// Deprecation description of the selected element(s). It can be provided if an element is marked as `deprecated`.
  required final pulumi.Input<String> deprecationDescription,

  /// Description of the selected proto element (e.g. a message, a method, a 'service' definition, or a field). Defaults to leading & trailing comments taken from the proto source definition of the proto element.
  required final pulumi.Input<String> description,

  /// String of comma or space separated case-sensitive words for which method/field name replacement will be disabled by go/api-docgen.
  required final pulumi.Input<String> disableReplacementWords,

  /// The selector is a comma-separated list of patterns for any element such as a method, a field, an enum value. Each pattern is a qualified name of the element which may end in "*", indicating a wildcard. Wildcards are only allowed at the end and for a whole component of the qualified name, i.e. "foo.*" is ok, but not "foo.b*" or "foo.*.bar". A wildcard will match one or more components. To specify a default for all applicable elements, the whole pattern "*" is used.
  required final pulumi.Input<String> selector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deprecationDescription': deprecationDescription,
      'description': description,
      'disableReplacementWords': disableReplacementWords,
      'selector': selector,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deprecationDescription: pulumi.decodeInput(
        map['deprecationDescription'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      disableReplacementWords: pulumi.decodeInput(
        map['disableReplacementWords'],
        pulumi.decodeString,
      ),
      selector: pulumi.decodeInput(map['selector'], pulumi.decodeString),
    );
  }
}
