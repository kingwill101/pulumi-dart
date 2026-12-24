// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getManagedZone.
class const GetManagedZoneResult({
  /// Created time.
  final String? createTime,

  /// Optional. Description of the resource.
  final String? description,

  /// DNS Name of the resource
  final String? dns,

  /// Optional. Resource labels to represent user-provided metadata. Refer to cloud documentation on labels for more details. https://cloud.google.com/compute/docs/labeling-resources
  final Map<String, String>? labels,

  /// Resource name of the Managed Zone. Format: projects/{project}/locations/global/managedZones/{managed_zone}
  final String? name,

  /// The name of the Target Project
  final String? targetProject,

  /// The name of the Target Project VPC Network
  final String? targetVpc,

  /// Updated time.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'description': ?description,
      'dns': ?dns,
      'labels': ?labels,
      'name': ?name,
      'targetProject': ?targetProject,
      'targetVpc': ?targetVpc,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      dns: pulumi.decodeOptional(map['dns'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      targetProject: pulumi.decodeOptional(
        map['targetProject'],
        pulumi.decodeString,
      ),
      targetVpc: pulumi.decodeOptional(map['targetVpc'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
