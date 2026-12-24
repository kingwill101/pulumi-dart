// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AuthorizedViewSubsetViewFamilySubset({
  /// Name of the column family to be included in the authorized view. The specified column family must exist in the parent table of this authorized view.
  required final pulumi.Input<String> familyName,

  /// A list of Base64-encoded prefixes for qualifiers of the column family to be included in the authorized view.
  /// Every qualifier starting with one of these prefixes is included in the authorized view. To provide access to all qualifiers, include the empty string as a prefix ("").
  final pulumi.Input<List<String>?>? qualifierPrefixes,

  /// A list of Base64-encoded individual exact column qualifiers of the column family to be included in the authorized view.
  final pulumi.Input<List<String>?>? qualifiers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'familyName': familyName,
      'qualifierPrefixes': ?qualifierPrefixes,
      'qualifiers': ?qualifiers,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      familyName: pulumi.decodeInput(map['familyName'], pulumi.decodeString),
      qualifierPrefixes: pulumi.decodeOptionalInput(
        map['qualifierPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      qualifiers: pulumi.decodeOptionalInput(
        map['qualifiers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
