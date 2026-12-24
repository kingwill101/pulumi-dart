// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location.dart';
import 'postgres_instance_properties.dart';
import 'postgres_instance_sku.dart';

/// {@template pulumi_azurearcdata_postgres_instance_args_doc}
/// The set of arguments for PostgresInstance.
/// {@endtemplate}
/// {@macro pulumi_azurearcdata_postgres_instance_args_doc}
class const PostgresInstanceArgs({
  /// The extendedLocation of the resource.
  final pulumi.Input<ExtendedLocation?>? extendedLocation,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Name of Postgres Instance
  final pulumi.Input<String?>? postgresInstanceName,

  /// null
  required final pulumi.Input<PostgresInstanceProperties> properties,

  /// The name of the Azure resource group
  required final pulumi.Input<String> resourceGroupName,

  /// Resource sku.
  final pulumi.Input<PostgresInstanceSku?>? sku,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'extendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocation,
            Map<String, dynamic>
          >(extendedLocation, (value) => value.toMap()),
      'location': ?location,
      'postgresInstanceName': ?postgresInstanceName,
      'properties':
          pulumi.Input.mapInputValue<
            PostgresInstanceProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'sku':
          ?pulumi.Input.mapOptionalInputValue<
            PostgresInstanceSku,
            Map<String, dynamic>
          >(sku, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      extendedLocation: pulumi.decodeOptionalObjectInput(
        map['extendedLocation'],
        ExtendedLocation.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      postgresInstanceName: pulumi.decodeOptionalInput(
        map['postgresInstanceName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        PostgresInstanceProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalObjectInput(
        map['sku'],
        PostgresInstanceSku.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
