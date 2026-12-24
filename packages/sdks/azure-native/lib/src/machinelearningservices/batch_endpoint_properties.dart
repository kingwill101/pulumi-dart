// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'batch_endpoint_defaults.dart';
import 'endpoint_auth_keys.dart';

/// Batch endpoint configuration.
class const BatchEndpointProperties({
  /// [Required] The authentication method for invoking the endpoint (data plane operation). Use 'Key' for key-based authentication. Use 'AMLToken' for Azure Machine Learning token-based authentication. Use 'AADToken' for Microsoft Entra token-based authentication.
  required final pulumi.Input<dynamic> authMode,

  /// Default values for Batch Endpoint
  final pulumi.Input<BatchEndpointDefaults?>? defaults,

  /// Description of the inference endpoint.
  final pulumi.Input<String?>? description,

  /// EndpointAuthKeys to set initially on an Endpoint.
  /// This property will always be returned as null. AuthKey values must be retrieved using the ListKeys API.
  final pulumi.Input<EndpointAuthKeys?>? keys,

  /// Property dictionary. Properties can be added, but not removed or altered.
  final pulumi.Input<Map<String, String>?>? properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authMode': authMode,
      'defaults':
          ?pulumi.Input.mapOptionalInputValue<
            BatchEndpointDefaults,
            Map<String, dynamic>
          >(defaults, (value) => value.toMap()),
      'description': ?description,
      'keys':
          ?pulumi.Input.mapOptionalInputValue<
            EndpointAuthKeys,
            Map<String, dynamic>
          >(keys, (value) => value.toMap()),
      'properties': ?properties,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authMode: pulumi.decodeInput(map['authMode'], (value) => value),
      defaults: pulumi.decodeOptionalObjectInput(
        map['defaults'],
        BatchEndpointDefaults.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      keys: pulumi.decodeOptionalObjectInput(
        map['keys'],
        EndpointAuthKeys.fromMap,
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
