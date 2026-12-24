import 'package:pulumi/pulumi.dart' as pulumi;

import 'akri_connector_template_aio_metadata_response.dart';
import 'akri_connector_template_device_inbound_endpoint_type_response.dart';
import 'akri_connector_template_diagnostics_response.dart';
import 'akri_connector_template_helm_configuration_response.dart';
import 'akri_connector_template_managed_configuration_response.dart';
import 'akri_connectors_mqtt_connection_configuration_response.dart';

/// AkriConnectorTemplate properties.
class const AkriConnectorTemplatePropertiesResponse({
  /// Metadata about AIO.
  final pulumi.Input<AkriConnectorTemplateAioMetadataResponse?>? aioMetadata,

  /// Device inbound endpoint types.
  required final pulumi.Input<
    List<AkriConnectorTemplateDeviceInboundEndpointTypeResponse>
  >
  deviceInboundEndpointTypes,

  /// Diagnostics settings for the Connector template.
  final pulumi.Input<AkriConnectorTemplateDiagnosticsResponse?>? diagnostics,

  /// Mqtt connection configuration settings.
  final pulumi.Input<AkriConnectorsMqttConnectionConfigurationResponse?>?
  mqttConnectionConfiguration,

  /// The status of the last operation.
  required final pulumi.Input<String> provisioningState,

  /// The runtime configuration for the Connector template.
  required final pulumi.Input<dynamic> runtimeConfiguration,
}) {
  /// Typed view of [runtimeConfiguration].
  pulumi.Output<
    AkriConnectorTemplatePropertiesResponseRuntimeConfigurationUnion
  >
  get runtimeConfigurationValue =>
      pulumi.decodeUnionInput<
        AkriConnectorTemplatePropertiesResponseRuntimeConfigurationUnion
      >(
        runtimeConfiguration,
        AkriConnectorTemplatePropertiesResponseRuntimeConfigurationUnion
            .fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aioMetadata':
          ?pulumi.Input.mapOptionalInputValue<
            AkriConnectorTemplateAioMetadataResponse,
            Map<String, dynamic>
          >(aioMetadata, (value) => value.toMap()),
      'deviceInboundEndpointTypes':
          pulumi.Input.mapInputValue<
            List<AkriConnectorTemplateDeviceInboundEndpointTypeResponse>,
            List<Map<String, dynamic>>
          >(
            deviceInboundEndpointTypes,
            (value) =>
                pulumi.Input.encodeList<
                  AkriConnectorTemplateDeviceInboundEndpointTypeResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'diagnostics':
          ?pulumi.Input.mapOptionalInputValue<
            AkriConnectorTemplateDiagnosticsResponse,
            Map<String, dynamic>
          >(diagnostics, (value) => value.toMap()),
      'mqttConnectionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AkriConnectorsMqttConnectionConfigurationResponse,
            Map<String, dynamic>
          >(mqttConnectionConfiguration, (value) => value.toMap()),
      'provisioningState': provisioningState,
      'runtimeConfiguration': runtimeConfiguration,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aioMetadata: pulumi.decodeOptionalObjectInput(
        map['aioMetadata'],
        AkriConnectorTemplateAioMetadataResponse.fromMap,
      ),
      deviceInboundEndpointTypes: pulumi.decodeInput(
        map['deviceInboundEndpointTypes'],
        (value) => pulumi.decodeObjectList(
          value,
          AkriConnectorTemplateDeviceInboundEndpointTypeResponse.fromMap,
        ),
      ),
      diagnostics: pulumi.decodeOptionalObjectInput(
        map['diagnostics'],
        AkriConnectorTemplateDiagnosticsResponse.fromMap,
      ),
      mqttConnectionConfiguration: pulumi.decodeOptionalObjectInput(
        map['mqttConnectionConfiguration'],
        AkriConnectorsMqttConnectionConfigurationResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      runtimeConfiguration: pulumi.decodeInput(
        map['runtimeConfiguration'],
        (value) => value,
      ),
    );
  }
}

/// Typed variants selected by the 'runtimeConfigurationType' wire property.
sealed class AkriConnectorTemplatePropertiesResponseRuntimeConfigurationUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AkriConnectorTemplatePropertiesResponseRuntimeConfigurationUnion item =>
      item,
    AkriConnectorTemplateHelmConfigurationResponse item =>
      AkriConnectorTemplatePropertiesResponseRuntimeConfigurationUnionAsAkriConnectorTemplateHelmConfigurationResponse(
        item,
      ),
    AkriConnectorTemplateManagedConfigurationResponse item =>
      AkriConnectorTemplatePropertiesResponseRuntimeConfigurationUnionAsAkriConnectorTemplateManagedConfigurationResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      AkriConnectorTemplatePropertiesResponseRuntimeConfigurationUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AkriConnectorTemplatePropertiesResponseRuntimeConfigurationUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['runtimeConfigurationType']) {
    'HelmConfiguration' =>
      AkriConnectorTemplatePropertiesResponseRuntimeConfigurationUnionAsAkriConnectorTemplateHelmConfigurationResponse(
        AkriConnectorTemplateHelmConfigurationResponse.fromMap(map),
      ),
    'ManagedConfiguration' =>
      AkriConnectorTemplatePropertiesResponseRuntimeConfigurationUnionAsAkriConnectorTemplateManagedConfigurationResponse(
        AkriConnectorTemplateManagedConfigurationResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AkriConnectorTemplatePropertiesResponseRuntimeConfigurationUnion discriminator',
    ),
  };
}

final class const AkriConnectorTemplatePropertiesResponseRuntimeConfigurationUnionAsAkriConnectorTemplateHelmConfigurationResponse(
  final AkriConnectorTemplateHelmConfigurationResponse value,
) extends AkriConnectorTemplatePropertiesResponseRuntimeConfigurationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'runtimeConfigurationType': 'HelmConfiguration',
    ...value.toMap(),
  };
}

final class const AkriConnectorTemplatePropertiesResponseRuntimeConfigurationUnionAsAkriConnectorTemplateManagedConfigurationResponse(
  final AkriConnectorTemplateManagedConfigurationResponse value,
) extends AkriConnectorTemplatePropertiesResponseRuntimeConfigurationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'runtimeConfigurationType': 'ManagedConfiguration',
    ...value.toMap(),
  };
}
