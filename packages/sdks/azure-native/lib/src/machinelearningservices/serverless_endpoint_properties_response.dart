// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'content_safety_response.dart';
import 'model_settings_response.dart';
import 'serverless_inference_endpoint_response.dart';

class const ServerlessEndpointPropertiesResponse({
  /// [Required] Specifies the authentication mode for the Serverless endpoint.
  required final pulumi.Input<String> authMode,

  /// Specifies the content safety options. If omitted, the default content safety settings will be configured
  final pulumi.Input<ContentSafetyResponse?>? contentSafety,

  /// The current state of the ServerlessEndpoint.
  required final pulumi.Input<String> endpointState,

  /// The inference uri to target when making requests against the serverless endpoint
  required final pulumi.Input<ServerlessInferenceEndpointResponse>
  inferenceEndpoint,

  /// The MarketplaceSubscription Azure ID associated to this ServerlessEndpoint.
  required final pulumi.Input<String> marketplaceSubscriptionId,

  /// The model settings (model id) for the model being serviced on the ServerlessEndpoint.
  final pulumi.Input<ModelSettingsResponse?>? modelSettings,

  /// State of endpoint provisioning.
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authMode': authMode,
      'contentSafety':
          ?pulumi.Input.mapOptionalInputValue<
            ContentSafetyResponse,
            Map<String, dynamic>
          >(contentSafety, (value) => value.toMap()),
      'endpointState': endpointState,
      'inferenceEndpoint':
          pulumi.Input.mapInputValue<
            ServerlessInferenceEndpointResponse,
            Map<String, dynamic>
          >(inferenceEndpoint, (value) => value.toMap()),
      'marketplaceSubscriptionId': marketplaceSubscriptionId,
      'modelSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ModelSettingsResponse,
            Map<String, dynamic>
          >(modelSettings, (value) => value.toMap()),
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authMode: pulumi.decodeInput(map['authMode'], pulumi.decodeString),
      contentSafety: pulumi.decodeOptionalObjectInput(
        map['contentSafety'],
        ContentSafetyResponse.fromMap,
      ),
      endpointState: pulumi.decodeInput(
        map['endpointState'],
        pulumi.decodeString,
      ),
      inferenceEndpoint: pulumi.decodeObjectInput(
        map['inferenceEndpoint'],
        ServerlessInferenceEndpointResponse.fromMap,
      ),
      marketplaceSubscriptionId: pulumi.decodeInput(
        map['marketplaceSubscriptionId'],
        pulumi.decodeString,
      ),
      modelSettings: pulumi.decodeOptionalObjectInput(
        map['modelSettings'],
        ModelSettingsResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
