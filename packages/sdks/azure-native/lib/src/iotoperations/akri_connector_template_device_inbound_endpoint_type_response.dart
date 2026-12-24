// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'akri_connector_template_device_inbound_endpoint_configuration_schema_refs_response.dart';

/// AkriConnectorTemplateDeviceInboundEndpointType properties.
class const AkriConnectorTemplateDeviceInboundEndpointTypeResponse({
  /// The configuration schema references for the device inbound endpoint.
  final pulumi.Input<
    AkriConnectorTemplateDeviceInboundEndpointConfigurationSchemaRefsResponse?
  >?
  configurationSchemaRefs,

  /// A description of the device inbound endpoint.
  final pulumi.Input<String?>? description,

  /// The type of the device inbound endpoint.
  required final pulumi.Input<String> endpointType,

  /// The version of the device inbound endpoint.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationSchemaRefs':
          ?pulumi.Input.mapOptionalInputValue<
            AkriConnectorTemplateDeviceInboundEndpointConfigurationSchemaRefsResponse,
            Map<String, dynamic>
          >(configurationSchemaRefs, (value) => value.toMap()),
      'description': ?description,
      'endpointType': endpointType,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationSchemaRefs: pulumi.decodeOptionalObjectInput(
        map['configurationSchemaRefs'],
        AkriConnectorTemplateDeviceInboundEndpointConfigurationSchemaRefsResponse
            .fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      endpointType: pulumi.decodeInput(
        map['endpointType'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
