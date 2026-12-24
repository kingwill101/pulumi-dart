// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the pattern for an alias path.
class const AliasPatternResponse({
  /// The alias pattern phrase.
  final pulumi.Input<String?>? phrase,

  /// The type of alias pattern
  final pulumi.Input<String?>? type,

  /// The alias pattern variable.
  final pulumi.Input<String?>? variable,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'phrase': ?phrase,
      'type': ?type,
      'variable': ?variable,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      phrase: pulumi.decodeOptionalInput(map['phrase'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      variable: pulumi.decodeOptionalInput(
        map['variable'],
        pulumi.decodeString,
      ),
    );
  }
}
