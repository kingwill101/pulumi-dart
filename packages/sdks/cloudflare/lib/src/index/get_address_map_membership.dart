// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAddressMapMembership({
  /// Controls whether the membership can be deleted via the API or not.
  required final pulumi.Input<bool> canDelete,
  required final pulumi.Input<String> createdAt,

  /// The identifier for the membership (eg. a zone or account tag).
  required final pulumi.Input<String> identifier,

  /// The type of the membership.
  /// Available values: "zone", "account".
  required final pulumi.Input<String> kind,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'canDelete': canDelete,
      'createdAt': createdAt,
      'identifier': identifier,
      'kind': kind,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      canDelete: pulumi.decodeInput(map['canDelete'], pulumi.decodeBool),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      identifier: pulumi.decodeInput(map['identifier'], pulumi.decodeString),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
    );
  }
}
