// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Reference to another Cloud SQL instance.
class const InstanceReferenceSqladminV1beta4({
  /// The name of the Cloud SQL instance being referenced. This does not include the project ID.
  final pulumi.Input<String?>? name,

  /// The project ID of the Cloud SQL instance being referenced. The default is the same project ID as the instance references it.
  final pulumi.Input<String?>? project,

  /// The region of the Cloud SQL instance being referenced.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'project': ?project,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
