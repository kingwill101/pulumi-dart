// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_identity_reference_response.dart';

/// Properties related to EventHub.
class const EventHubResponse({
  /// Specifies the authentication type being used for connecting to the endpoint. Defaults to 'KeyBased'. If 'KeyBased' is selected, a connection string must be specified (at least the primary connection string). If 'IdentityBased' is select, the endpointUri and entityPath properties must be specified.
  final pulumi.Input<String?>? authenticationType,

  /// PrimaryConnectionString of the endpoint for key-based authentication. Will be obfuscated during read.
  final pulumi.Input<String?>? connectionStringPrimaryKey,

  /// SecondaryConnectionString of the endpoint for key-based authentication. Will be obfuscated during read.
  final pulumi.Input<String?>? connectionStringSecondaryKey,

  /// Time when the Endpoint was added to DigitalTwinsInstance.
  required final pulumi.Input<String> createdTime,

  /// Dead letter storage secret for key-based authentication. Will be obfuscated during read.
  final pulumi.Input<String?>? deadLetterSecret,

  /// Dead letter storage URL for identity-based authentication.
  final pulumi.Input<String?>? deadLetterUri,

  /// The type of Digital Twins endpoint
  /// Expected value is 'EventHub'.
  required final pulumi.Input<String> endpointType,

  /// The URL of the EventHub namespace for identity-based authentication. It must include the protocol 'sb://'.
  final pulumi.Input<String?>? endpointUri,

  /// The EventHub name in the EventHub namespace for identity-based authentication.
  final pulumi.Input<String?>? entityPath,

  /// Managed identity properties for the endpoint.
  final pulumi.Input<ManagedIdentityReferenceResponse?>? identity,

  /// The provisioning state.
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationType': ?authenticationType,
      'connectionStringPrimaryKey': ?connectionStringPrimaryKey,
      'connectionStringSecondaryKey': ?connectionStringSecondaryKey,
      'createdTime': createdTime,
      'deadLetterSecret': ?deadLetterSecret,
      'deadLetterUri': ?deadLetterUri,
      'endpointType': endpointType,
      'endpointUri': ?endpointUri,
      'entityPath': ?entityPath,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedIdentityReferenceResponse,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationType: pulumi.decodeOptionalInput(
        map['authenticationType'],
        pulumi.decodeString,
      ),
      connectionStringPrimaryKey: pulumi.decodeOptionalInput(
        map['connectionStringPrimaryKey'],
        pulumi.decodeString,
      ),
      connectionStringSecondaryKey: pulumi.decodeOptionalInput(
        map['connectionStringSecondaryKey'],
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
      endpointUri: pulumi.decodeOptionalInput(
        map['endpointUri'],
        pulumi.decodeString,
      ),
      entityPath: pulumi.decodeOptionalInput(
        map['entityPath'],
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
    );
  }
}
