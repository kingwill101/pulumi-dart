// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The storage services details
class const StorageServicesForPutRequestResponse({
  /// The storage services resource id
  final pulumi.Input<String?>? resourceId,

  /// The user assigned identity to be used to grant permissions
  final pulumi.Input<String?>? userAssignedIdentity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceId': ?resourceId,
      'userAssignedIdentity': ?userAssignedIdentity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
      userAssignedIdentity: pulumi.decodeOptionalInput(
        map['userAssignedIdentity'],
        pulumi.decodeString,
      ),
    );
  }
}
