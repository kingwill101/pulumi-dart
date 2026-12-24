// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Details for managed resource group assigned identities.
class const ManagedResourceGroupAssignedIdentitiesResponse({
  /// Identity principal Id
  final pulumi.Input<String?>? principalId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'principalId': ?principalId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      principalId: pulumi.decodeOptionalInput(
        map['principalId'],
        pulumi.decodeString,
      ),
    );
  }
}
