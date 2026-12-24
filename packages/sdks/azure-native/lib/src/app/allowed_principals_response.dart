// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The configuration settings of the Azure Active Directory allowed principals.
class const AllowedPrincipalsResponse({
  /// The list of the allowed groups.
  final pulumi.Input<List<String>?>? groups,

  /// The list of the allowed identities.
  final pulumi.Input<List<String>?>? identities,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'groups': ?groups, 'identities': ?identities};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groups: pulumi.decodeOptionalInput(
        map['groups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      identities: pulumi.decodeOptionalInput(
        map['identities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
