// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location.dart';
import 'sql_managed_instance_properties.dart';
import 'sql_managed_instance_sku.dart';

/// {@template pulumi_azurearcdata_sql_managed_instance_args_doc}
/// The set of arguments for SqlManagedInstance.
/// {@endtemplate}
/// {@macro pulumi_azurearcdata_sql_managed_instance_args_doc}
class const SqlManagedInstanceArgs({
  /// The extendedLocation of the resource.
  final pulumi.Input<ExtendedLocation?>? extendedLocation,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// null
  required final pulumi.Input<SqlManagedInstanceProperties> properties,

  /// The name of the Azure resource group
  required final pulumi.Input<String> resourceGroupName,

  /// Resource sku.
  final pulumi.Input<SqlManagedInstanceSku?>? sku,

  /// Name of SQL Managed Instance
  final pulumi.Input<String?>? sqlManagedInstanceName,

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
      'properties':
          pulumi.Input.mapInputValue<
            SqlManagedInstanceProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'sku':
          ?pulumi.Input.mapOptionalInputValue<
            SqlManagedInstanceSku,
            Map<String, dynamic>
          >(sku, (value) => value.toMap()),
      'sqlManagedInstanceName': ?sqlManagedInstanceName,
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
      properties: pulumi.decodeObjectInput(
        map['properties'],
        SqlManagedInstanceProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalObjectInput(
        map['sku'],
        SqlManagedInstanceSku.fromMap,
      ),
      sqlManagedInstanceName: pulumi.decodeOptionalInput(
        map['sqlManagedInstanceName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
