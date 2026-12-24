// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The definition of a canonical profile property.
class const CanonicalProfileDefinitionResponseProperties({
  /// Profile name.
  final pulumi.Input<String?>? profileName,

  /// Property name of profile.
  final pulumi.Input<String?>? profilePropertyName,

  /// The rank.
  final pulumi.Input<int?>? rank,

  /// Type of canonical property value.
  final pulumi.Input<String?>? type,

  /// Value of the canonical property.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'profileName': ?profileName,
      'profilePropertyName': ?profilePropertyName,
      'rank': ?rank,
      'type': ?type,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      profileName: pulumi.decodeOptionalInput(
        map['profileName'],
        pulumi.decodeString,
      ),
      profilePropertyName: pulumi.decodeOptionalInput(
        map['profilePropertyName'],
        pulumi.decodeString,
      ),
      rank: pulumi.decodeOptionalInput(map['rank'], pulumi.decodeInt),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
