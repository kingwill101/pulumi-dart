// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'iot_event_hub_ingestion_endpoint_configuration.dart';
import 'iot_mapping_properties.dart';
import 'service_managed_identity_identity.dart';

/// {@template pulumi_healthcareapis_iot_connector_args_doc}
/// The set of arguments for IotConnector.
/// {@endtemplate}
/// {@macro pulumi_healthcareapis_iot_connector_args_doc}
class const IotConnectorArgs({
  /// Device Mappings.
  final pulumi.Input<IotMappingProperties?>? deviceMapping,

  /// Setting indicating whether the service has a managed identity associated with it.
  final pulumi.Input<ServiceManagedIdentityIdentity?>? identity,

  /// Source configuration.
  final pulumi.Input<IotEventHubIngestionEndpointConfiguration?>?
  ingestionEndpointConfiguration,

  /// The name of IoT Connector resource.
  final pulumi.Input<String?>? iotConnectorName,

  /// The resource location.
  final pulumi.Input<String?>? location,

  /// The name of the resource group that contains the service instance.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The name of workspace resource.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deviceMapping':
          ?pulumi.Input.mapOptionalInputValue<
            IotMappingProperties,
            Map<String, dynamic>
          >(deviceMapping, (value) => value.toMap()),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceManagedIdentityIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'ingestionEndpointConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            IotEventHubIngestionEndpointConfiguration,
            Map<String, dynamic>
          >(ingestionEndpointConfiguration, (value) => value.toMap()),
      'iotConnectorName': ?iotConnectorName,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deviceMapping: pulumi.decodeOptionalObjectInput(
        map['deviceMapping'],
        IotMappingProperties.fromMap,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ServiceManagedIdentityIdentity.fromMap,
      ),
      ingestionEndpointConfiguration: pulumi.decodeOptionalObjectInput(
        map['ingestionEndpointConfiguration'],
        IotEventHubIngestionEndpointConfiguration.fromMap,
      ),
      iotConnectorName: pulumi.decodeOptionalInput(
        map['iotConnectorName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
