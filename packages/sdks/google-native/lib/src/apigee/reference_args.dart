// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigee_v1_reference_args_doc}
/// The set of arguments for Reference.
/// {@endtemplate}
/// {@macro pulumi_apigee_v1_reference_args_doc}
class const ReferenceArgs({
  /// Optional. A human-readable description of this reference.
  final pulumi.Input<String?>? description,
  required final pulumi.Input<String> environmentId,

  /// The resource id of this reference. Values must match the regular expression [\w\s\-.]+.
  final pulumi.Input<String?>? name,
  required final pulumi.Input<String> organizationId,

  /// The id of the resource to which this reference refers. Must be the id of a resource that exists in the parent environment and is of the given resource_type.
  required final pulumi.Input<String> refers,

  /// The type of resource referred to by this reference. Valid values are 'KeyStore' or 'TrustStore'.
  final pulumi.Input<String?>? resourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'environmentId': environmentId,
      'name': ?name,
      'organizationId': organizationId,
      'refers': refers,
      'resourceType': ?resourceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      environmentId: pulumi.decodeInput(
        map['environmentId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      refers: pulumi.decodeInput(map['refers'], pulumi.decodeString),
      resourceType: pulumi.decodeOptionalInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
    );
  }
}
