// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AddressMapMembership({
  /// The identifier for the membership (eg. a zone or account tag).
  final pulumi.Input<String?>? identifier,

  /// The type of the membership.
  /// Available values: "zone", "account".
  final pulumi.Input<String?>? kind,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'identifier': ?identifier, 'kind': ?kind};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identifier: pulumi.decodeOptionalInput(
        map['identifier'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
    );
  }
}
