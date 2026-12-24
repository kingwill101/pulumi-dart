// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'databricks_properties.dart';

/// A DataFactory compute.
class const Databricks({
  /// Location for the underlying compute
  final pulumi.Input<String?>? computeLocation,

  /// The type of compute
  /// Expected value is 'Databricks'.
  required final pulumi.Input<String> computeType,

  /// The description of the Machine Learning compute.
  final pulumi.Input<String?>? description,

  /// Opt-out of local authentication and ensure customers can use only MSI and AAD exclusively for authentication.
  final pulumi.Input<bool?>? disableLocalAuth,

  /// Properties of Databricks
  final pulumi.Input<DatabricksProperties?>? properties,

  /// ARM resource id of the underlying compute
  final pulumi.Input<String?>? resourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'computeLocation': ?computeLocation,
      'computeType': computeType,
      'description': ?description,
      'disableLocalAuth': ?disableLocalAuth,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            DatabricksProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceId': ?resourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      computeLocation: pulumi.decodeOptionalInput(
        map['computeLocation'],
        pulumi.decodeString,
      ),
      computeType: pulumi.decodeInput(map['computeType'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      disableLocalAuth: pulumi.decodeOptionalInput(
        map['disableLocalAuth'],
        pulumi.decodeBool,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        DatabricksProperties.fromMap,
      ),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
