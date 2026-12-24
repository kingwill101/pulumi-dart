// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity.dart';
import 'sensor_integration.dart';

/// {@template pulumi_agfoodplatform_data_manager_for_agriculture_resource_args_doc}
/// The set of arguments for DataManagerForAgricultureResource.
/// {@endtemplate}
/// {@macro pulumi_agfoodplatform_data_manager_for_agriculture_resource_args_doc}
class const DataManagerForAgricultureResourceArgs({
  /// DataManagerForAgriculture resource name.
  final pulumi.Input<String?>? dataManagerForAgricultureResourceName,

  /// Identity for the resource.
  final pulumi.Input<Identity?>? identity,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Property to allow or block public traffic for an Azure Data Manager For Agriculture resource.
  final pulumi.Input<dynamic>? publicNetworkAccess,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Sensor integration request model.
  final pulumi.Input<SensorIntegration?>? sensorIntegration,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataManagerForAgricultureResourceName':
          ?dataManagerForAgricultureResourceName,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<Identity, Map<String, dynamic>>(
            identity,
            (value) => value.toMap(),
          ),
      'location': ?location,
      'publicNetworkAccess': ?publicNetworkAccess,
      'resourceGroupName': resourceGroupName,
      'sensorIntegration':
          ?pulumi.Input.mapOptionalInputValue<
            SensorIntegration,
            Map<String, dynamic>
          >(sensorIntegration, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataManagerForAgricultureResourceName: pulumi.decodeOptionalInput(
        map['dataManagerForAgricultureResourceName'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        Identity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sensorIntegration: pulumi.decodeOptionalObjectInput(
        map['sensorIntegration'],
        SensorIntegration.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
