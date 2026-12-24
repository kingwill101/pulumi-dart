// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_identity_reference_response.dart';

/// Properties related to EventGrid.
class const EventGridResponse({
  /// EventGrid secondary accesskey. Will be obfuscated during read.
  required final pulumi.Input<String> accessKey1,

  /// EventGrid secondary accesskey. Will be obfuscated during read.
  final pulumi.Input<String?>? accessKey2,

  /// Specifies the authentication type being used for connecting to the endpoint. Defaults to 'KeyBased'. If 'KeyBased' is selected, a connection string must be specified (at least the primary connection string). If 'IdentityBased' is select, the endpointUri and entityPath properties must be specified.
  final pulumi.Input<String?>? authenticationType,

  /// Time when the Endpoint was added to DigitalTwinsInstance.
  required final pulumi.Input<String> createdTime,

  /// Dead letter storage secret for key-based authentication. Will be obfuscated during read.
  final pulumi.Input<String?>? deadLetterSecret,

  /// Dead letter storage URL for identity-based authentication.
  final pulumi.Input<String?>? deadLetterUri,

  /// The type of Digital Twins endpoint
  /// Expected value is 'EventGrid'.
  required final pulumi.Input<String> endpointType,

  /// Managed identity properties for the endpoint.
  final pulumi.Input<ManagedIdentityReferenceResponse?>? identity,

  /// The provisioning state.
  required final pulumi.Input<String> provisioningState,

  /// EventGrid Topic Endpoint.
  required final pulumi.Input<String> topicEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessKey1': accessKey1,
      'accessKey2': ?accessKey2,
      'authenticationType': ?authenticationType,
      'createdTime': createdTime,
      'deadLetterSecret': ?deadLetterSecret,
      'deadLetterUri': ?deadLetterUri,
      'endpointType': endpointType,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedIdentityReferenceResponse,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'provisioningState': provisioningState,
      'topicEndpoint': topicEndpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessKey1: pulumi.decodeInput(map['accessKey1'], pulumi.decodeString),
      accessKey2: pulumi.decodeOptionalInput(
        map['accessKey2'],
        pulumi.decodeString,
      ),
      authenticationType: pulumi.decodeOptionalInput(
        map['authenticationType'],
        pulumi.decodeString,
      ),
      createdTime: pulumi.decodeInput(map['createdTime'], pulumi.decodeString),
      deadLetterSecret: pulumi.decodeOptionalInput(
        map['deadLetterSecret'],
        pulumi.decodeString,
      ),
      deadLetterUri: pulumi.decodeOptionalInput(
        map['deadLetterUri'],
        pulumi.decodeString,
      ),
      endpointType: pulumi.decodeInput(
        map['endpointType'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedIdentityReferenceResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      topicEndpoint: pulumi.decodeInput(
        map['topicEndpoint'],
        pulumi.decodeString,
      ),
    );
  }
}
