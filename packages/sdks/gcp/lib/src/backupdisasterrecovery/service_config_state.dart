// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ServiceConfig resources.
class const ServiceConfigState({
  /// The location in which the Service config is to be initialized.
  final pulumi.Input<String?>? location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The resource type to which the default service config will be applied.
  final pulumi.Input<String?>? resourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'project': ?project,
      'resourceType': ?resourceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      resourceType: pulumi.decodeOptionalInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
    );
  }
}
