// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getProject.
class const GetProjectResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Azure location where the resource exists.
  final String? location,
  final String? name,
  final String? resourceGroupName,
  final String? serviceName,

  /// The platform type of the migration source.
  final String? sourcePlatform,

  /// A mapping of tags to assigned to the resource.
  final Map<String, String>? tags,

  /// The platform type of the migration target.
  final String? targetPlatform,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'serviceName': ?serviceName,
      'sourcePlatform': ?sourcePlatform,
      'tags': ?tags,
      'targetPlatform': ?targetPlatform,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeOptional(
        map['serviceName'],
        pulumi.decodeString,
      ),
      sourcePlatform: pulumi.decodeOptional(
        map['sourcePlatform'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetPlatform: pulumi.decodeOptional(
        map['targetPlatform'],
        pulumi.decodeString,
      ),
    );
  }
}
