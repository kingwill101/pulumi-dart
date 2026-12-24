// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Managed service identity (user assigned identities)
class const SAPVirtualInstanceIdentity({
  /// The type of managed identity assigned to this resource.
  required final pulumi.Input<dynamic> type,

  /// The identities assigned to this resource by the user.
  final pulumi.Input<List<String>?>? userAssignedIdentities,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'type': type,
      'userAssignedIdentities': ?userAssignedIdentities,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeInput(map['type'], (value) => value),
      userAssignedIdentities: pulumi.decodeOptionalInput(
        map['userAssignedIdentities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
