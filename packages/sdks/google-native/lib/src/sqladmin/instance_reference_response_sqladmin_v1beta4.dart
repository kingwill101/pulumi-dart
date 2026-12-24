// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Reference to another Cloud SQL instance.
class const InstanceReferenceResponseSqladminV1beta4({
  /// The name of the Cloud SQL instance being referenced. This does not include the project ID.
  required final pulumi.Input<String> name,

  /// The project ID of the Cloud SQL instance being referenced. The default is the same project ID as the instance references it.
  required final pulumi.Input<String> project,

  /// The region of the Cloud SQL instance being referenced.
  required final pulumi.Input<String> region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'project': project,
      'region': region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
    );
  }
}
