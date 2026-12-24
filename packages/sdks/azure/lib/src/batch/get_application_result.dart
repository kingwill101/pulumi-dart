// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getApplication.
class const GetApplicationResult({
  final String? accountName,

  /// May packages within the application be overwritten using the same version string.
  final bool? allowUpdates,

  /// The package to use if a client requests the application but does not specify a version.
  final String? defaultVersion,

  /// The display name for the application.
  final String? displayName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The Batch application name.
  final String? name,
  final String? resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': ?accountName,
      'allowUpdates': ?allowUpdates,
      'defaultVersion': ?defaultVersion,
      'displayName': ?displayName,
      'id': ?id,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeOptional(
        map['accountName'],
        pulumi.decodeString,
      ),
      allowUpdates: pulumi.decodeOptional(
        map['allowUpdates'],
        pulumi.decodeBool,
      ),
      defaultVersion: pulumi.decodeOptional(
        map['defaultVersion'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
