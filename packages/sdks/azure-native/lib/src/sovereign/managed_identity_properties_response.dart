// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of managed identity, specifically including type and resource ID.
class const ManagedIdentityPropertiesResponse({
  /// The type of managed identity.
  required final pulumi.Input<String> type,

  /// The resource id of the managed identity.
  final pulumi.Input<String?>? userAssignedIdentityResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'type': type,
      'userAssignedIdentityResourceId': ?userAssignedIdentityResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      userAssignedIdentityResourceId: pulumi.decodeOptionalInput(
        map['userAssignedIdentityResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
