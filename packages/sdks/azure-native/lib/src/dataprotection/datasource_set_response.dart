// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'default_resource_properties_response.dart';

/// DatasourceSet details of datasource to be backed up
class const DatasourceSetResponse({
  /// DatasourceType of the resource.
  final pulumi.Input<String?>? datasourceType,

  /// Type of Datasource object, used to initialize the right inherited type
  final pulumi.Input<String?>? objectType,

  /// Full ARM ID of the resource. For azure resources, this is ARM ID. For non azure resources, this will be the ID created by backup service via Fabric/Vault.
  required final pulumi.Input<String> resourceID,

  /// Location of datasource.
  final pulumi.Input<String?>? resourceLocation,

  /// Unique identifier of the resource in the context of parent.
  final pulumi.Input<String?>? resourceName,

  /// Properties specific to data source set
  final pulumi.Input<DefaultResourcePropertiesResponse?>? resourceProperties,

  /// Resource Type of Datasource.
  final pulumi.Input<String?>? resourceType,

  /// Uri of the resource.
  final pulumi.Input<String?>? resourceUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasourceType': ?datasourceType,
      'objectType': ?objectType,
      'resourceID': resourceID,
      'resourceLocation': ?resourceLocation,
      'resourceName': ?resourceName,
      'resourceProperties':
          ?pulumi.Input.mapOptionalInputValue<
            DefaultResourcePropertiesResponse,
            Map<String, dynamic>
          >(resourceProperties, (value) => value.toMap()),
      'resourceType': ?resourceType,
      'resourceUri': ?resourceUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasourceType: pulumi.decodeOptionalInput(
        map['datasourceType'],
        pulumi.decodeString,
      ),
      objectType: pulumi.decodeOptionalInput(
        map['objectType'],
        pulumi.decodeString,
      ),
      resourceID: pulumi.decodeInput(map['resourceID'], pulumi.decodeString),
      resourceLocation: pulumi.decodeOptionalInput(
        map['resourceLocation'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeOptionalInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      resourceProperties: pulumi.decodeOptionalObjectInput(
        map['resourceProperties'],
        DefaultResourcePropertiesResponse.fromMap,
      ),
      resourceType: pulumi.decodeOptionalInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
      resourceUri: pulumi.decodeOptionalInput(
        map['resourceUri'],
        pulumi.decodeString,
      ),
    );
  }
}
