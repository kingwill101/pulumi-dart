// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_connectors_v1_managed_zone_args_doc}
/// The set of arguments for ManagedZone.
/// {@endtemplate}
/// {@macro pulumi_connectors_v1_managed_zone_args_doc}
class const ManagedZoneArgs({
  /// Optional. Description of the resource.
  final pulumi.Input<String?>? description,

  /// DNS Name of the resource
  required final pulumi.Input<String> dns,

  /// Optional. Resource labels to represent user-provided metadata. Refer to cloud documentation on labels for more details. https://cloud.google.com/compute/docs/labeling-resources
  final pulumi.Input<Map<String, String>?>? labels,

  /// Required. Identifier to assign to the ManagedZone. Must be unique within scope of the parent resource.
  required final pulumi.Input<String> managedZoneId,
  final pulumi.Input<String?>? project,

  /// The name of the Target Project
  required final pulumi.Input<String> targetProject,

  /// The name of the Target Project VPC Network
  required final pulumi.Input<String> targetVpc,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'dns': dns,
      'labels': ?labels,
      'managedZoneId': managedZoneId,
      'project': ?project,
      'targetProject': targetProject,
      'targetVpc': targetVpc,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      dns: pulumi.decodeInput(map['dns'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      managedZoneId: pulumi.decodeInput(
        map['managedZoneId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      targetProject: pulumi.decodeInput(
        map['targetProject'],
        pulumi.decodeString,
      ),
      targetVpc: pulumi.decodeInput(map['targetVpc'], pulumi.decodeString),
    );
  }
}
