// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'schema_registry_ref_response.dart';

/// The properties of the Instance resource.
class const InstancePropertiesResponse({
  /// Detailed description of the Instance.
  final pulumi.Input<String?>? description,

  /// The status of the last operation.
  required final pulumi.Input<String> provisioningState,

  /// The reference to the Schema Registry for this AIO Instance.
  required final pulumi.Input<SchemaRegistryRefResponse> schemaRegistryRef,

  /// The Azure IoT Operations version.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'provisioningState': provisioningState,
      'schemaRegistryRef':
          pulumi.Input.mapInputValue<
            SchemaRegistryRefResponse,
            Map<String, dynamic>
          >(schemaRegistryRef, (value) => value.toMap()),
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      schemaRegistryRef: pulumi.decodeObjectInput(
        map['schemaRegistryRef'],
        SchemaRegistryRefResponse.fromMap,
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
