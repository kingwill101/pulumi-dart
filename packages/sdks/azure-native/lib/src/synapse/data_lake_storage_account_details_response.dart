// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Details of the data lake storage account associated with the workspace
class const DataLakeStorageAccountDetailsResponse({
  /// Account URL
  final pulumi.Input<String?>? accountUrl,

  /// Create managed private endpoint to this storage account or not
  final pulumi.Input<bool?>? createManagedPrivateEndpoint,

  /// Filesystem name
  final pulumi.Input<String?>? filesystem,

  /// ARM resource Id of this storage account
  final pulumi.Input<String?>? resourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountUrl': ?accountUrl,
      'createManagedPrivateEndpoint': ?createManagedPrivateEndpoint,
      'filesystem': ?filesystem,
      'resourceId': ?resourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountUrl: pulumi.decodeOptionalInput(
        map['accountUrl'],
        pulumi.decodeString,
      ),
      createManagedPrivateEndpoint: pulumi.decodeOptionalInput(
        map['createManagedPrivateEndpoint'],
        pulumi.decodeBool,
      ),
      filesystem: pulumi.decodeOptionalInput(
        map['filesystem'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
