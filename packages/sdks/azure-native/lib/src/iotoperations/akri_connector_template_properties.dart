// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'akri_connector_template_aio_metadata.dart';
import 'akri_connector_template_device_inbound_endpoint_type.dart';
import 'akri_connector_template_diagnostics.dart';
import 'akri_connectors_mqtt_connection_configuration.dart';

/// AkriConnectorTemplate properties.
class const AkriConnectorTemplateProperties({
  /// Metadata about AIO.
  final pulumi.Input<AkriConnectorTemplateAioMetadata?>? aioMetadata,

  /// Device inbound endpoint types.
  required final pulumi.Input<
    List<AkriConnectorTemplateDeviceInboundEndpointType>
  >
  deviceInboundEndpointTypes,

  /// Diagnostics settings for the Connector template.
  final pulumi.Input<AkriConnectorTemplateDiagnostics?>? diagnostics,

  /// Mqtt connection configuration settings.
  final pulumi.Input<AkriConnectorsMqttConnectionConfiguration?>?
  mqttConnectionConfiguration,

  /// The runtime configuration for the Connector template.
  required final pulumi.Input<dynamic> runtimeConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aioMetadata':
          ?pulumi.Input.mapOptionalInputValue<
            AkriConnectorTemplateAioMetadata,
            Map<String, dynamic>
          >(aioMetadata, (value) => value.toMap()),
      'deviceInboundEndpointTypes':
          pulumi.Input.mapInputValue<
            List<AkriConnectorTemplateDeviceInboundEndpointType>,
            List<Map<String, dynamic>>
          >(
            deviceInboundEndpointTypes,
            (value) =>
                pulumi.Input.encodeList<
                  AkriConnectorTemplateDeviceInboundEndpointType,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'diagnostics':
          ?pulumi.Input.mapOptionalInputValue<
            AkriConnectorTemplateDiagnostics,
            Map<String, dynamic>
          >(diagnostics, (value) => value.toMap()),
      'mqttConnectionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AkriConnectorsMqttConnectionConfiguration,
            Map<String, dynamic>
          >(mqttConnectionConfiguration, (value) => value.toMap()),
      'runtimeConfiguration': runtimeConfiguration,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aioMetadata: pulumi.decodeOptionalObjectInput(
        map['aioMetadata'],
        AkriConnectorTemplateAioMetadata.fromMap,
      ),
      deviceInboundEndpointTypes: pulumi.decodeInput(
        map['deviceInboundEndpointTypes'],
        (value) => pulumi.decodeObjectList(
          value,
          AkriConnectorTemplateDeviceInboundEndpointType.fromMap,
        ),
      ),
      diagnostics: pulumi.decodeOptionalObjectInput(
        map['diagnostics'],
        AkriConnectorTemplateDiagnostics.fromMap,
      ),
      mqttConnectionConfiguration: pulumi.decodeOptionalObjectInput(
        map['mqttConnectionConfiguration'],
        AkriConnectorsMqttConnectionConfiguration.fromMap,
      ),
      runtimeConfiguration: pulumi.decodeInput(
        map['runtimeConfiguration'],
        (value) => value,
      ),
    );
  }
}
