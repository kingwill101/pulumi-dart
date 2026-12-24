// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'batch_endpoint_defaults_response.dart';

/// Batch endpoint configuration.
class const BatchEndpointPropertiesResponse({
  /// [Required] The authentication method for invoking the endpoint (data plane operation). Use 'Key' for key-based authentication. Use 'AMLToken' for Azure Machine Learning token-based authentication. Use 'AADToken' for Microsoft Entra token-based authentication.
  required final pulumi.Input<String> authMode,

  /// Default values for Batch Endpoint
  final pulumi.Input<BatchEndpointDefaultsResponse?>? defaults,

  /// Description of the inference endpoint.
  final pulumi.Input<String?>? description,

  /// Property dictionary. Properties can be added, but not removed or altered.
  final pulumi.Input<Map<String, String>?>? properties,

  /// Provisioning state for the endpoint.
  required final pulumi.Input<String> provisioningState,

  /// Endpoint URI.
  required final pulumi.Input<String> scoringUri,

  /// Endpoint Swagger URI.
  required final pulumi.Input<String> swaggerUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authMode': authMode,
      'defaults':
          ?pulumi.Input.mapOptionalInputValue<
            BatchEndpointDefaultsResponse,
            Map<String, dynamic>
          >(defaults, (value) => value.toMap()),
      'description': ?description,
      'properties': ?properties,
      'provisioningState': provisioningState,
      'scoringUri': scoringUri,
      'swaggerUri': swaggerUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authMode: pulumi.decodeInput(map['authMode'], pulumi.decodeString),
      defaults: pulumi.decodeOptionalObjectInput(
        map['defaults'],
        BatchEndpointDefaultsResponse.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      scoringUri: pulumi.decodeInput(map['scoringUri'], pulumi.decodeString),
      swaggerUri: pulumi.decodeInput(map['swaggerUri'], pulumi.decodeString),
    );
  }
}
