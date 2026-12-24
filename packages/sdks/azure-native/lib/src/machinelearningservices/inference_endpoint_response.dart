// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'request_configuration_response.dart';
import 'string_string_key_value_pair_response.dart';

/// InferenceEndpoint configuration
class const InferenceEndpointResponse({
  /// [Required] Authentication mode for the endpoint.
  required final pulumi.Input<String> authMode,

  /// Description of the resource.
  final pulumi.Input<String?>? description,

  /// Endpoint URI for the inference endpoint.
  required final pulumi.Input<String> endpointUri,

  /// [Required] Group within the same pool with which this endpoint needs to be associated with.
  required final pulumi.Input<String> groupName,

  /// Property dictionary. Properties can be added, but not removed or altered.
  final pulumi.Input<List<StringStringKeyValuePairResponse>?>? properties,

  /// Provisioning state for the endpoint.
  required final pulumi.Input<String> provisioningState,

  /// RequestConfiguration for endpoint.
  final pulumi.Input<RequestConfigurationResponse?>? requestConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authMode': authMode,
      'description': ?description,
      'endpointUri': endpointUri,
      'groupName': groupName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            List<StringStringKeyValuePairResponse>,
            List<Map<String, dynamic>>
          >(
            properties,
            (value) =>
                pulumi.Input.encodeList<
                  StringStringKeyValuePairResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisioningState': provisioningState,
      'requestConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            RequestConfigurationResponse,
            Map<String, dynamic>
          >(requestConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authMode: pulumi.decodeInput(map['authMode'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      endpointUri: pulumi.decodeInput(map['endpointUri'], pulumi.decodeString),
      groupName: pulumi.decodeInput(map['groupName'], pulumi.decodeString),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeObjectList(
          value,
          StringStringKeyValuePairResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      requestConfiguration: pulumi.decodeOptionalObjectInput(
        map['requestConfiguration'],
        RequestConfigurationResponse.fromMap,
      ),
    );
  }
}
