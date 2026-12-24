// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'secret_resource_properties.dart';

/// {@template pulumi_servicefabricmesh_secret_args_doc}
/// The set of arguments for Secret.
/// {@endtemplate}
/// {@macro pulumi_servicefabricmesh_secret_args_doc}
class const SecretArgs({
  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Describes the properties of a secret resource.
  required final pulumi.Input<SecretResourceProperties> properties,

  /// Azure resource group name
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the secret resource.
  final pulumi.Input<String?>? secretResourceName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'properties':
          pulumi.Input.mapInputValue<
            SecretResourceProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'secretResourceName': ?secretResourceName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        SecretResourceProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      secretResourceName: pulumi.decodeOptionalInput(
        map['secretResourceName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
