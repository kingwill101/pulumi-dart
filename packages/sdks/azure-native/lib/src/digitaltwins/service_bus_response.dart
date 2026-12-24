// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_identity_reference_response.dart';

/// Properties related to ServiceBus.
class const ServiceBusResponse({
  /// Specifies the authentication type being used for connecting to the endpoint. Defaults to 'KeyBased'. If 'KeyBased' is selected, a connection string must be specified (at least the primary connection string). If 'IdentityBased' is select, the endpointUri and entityPath properties must be specified.
  final pulumi.Input<String?>? authenticationType,

  /// Time when the Endpoint was added to DigitalTwinsInstance.
  required final pulumi.Input<String> createdTime,

  /// Dead letter storage secret for key-based authentication. Will be obfuscated during read.
  final pulumi.Input<String?>? deadLetterSecret,

  /// Dead letter storage URL for identity-based authentication.
  final pulumi.Input<String?>? deadLetterUri,

  /// The type of Digital Twins endpoint
  /// Expected value is 'ServiceBus'.
  required final pulumi.Input<String> endpointType,

  /// The URL of the ServiceBus namespace for identity-based authentication. It must include the protocol 'sb://'.
  final pulumi.Input<String?>? endpointUri,

  /// The ServiceBus Topic name for identity-based authentication.
  final pulumi.Input<String?>? entityPath,

  /// Managed identity properties for the endpoint.
  final pulumi.Input<ManagedIdentityReferenceResponse?>? identity,

  /// PrimaryConnectionString of the endpoint for key-based authentication. Will be obfuscated during read.
  final pulumi.Input<String?>? primaryConnectionString,

  /// The provisioning state.
  required final pulumi.Input<String> provisioningState,

  /// SecondaryConnectionString of the endpoint for key-based authentication. Will be obfuscated during read.
  final pulumi.Input<String?>? secondaryConnectionString,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationType': ?authenticationType,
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
      'primaryConnectionString': ?primaryConnectionString,
      'provisioningState': provisioningState,
      'secondaryConnectionString': ?secondaryConnectionString,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
      primaryConnectionString: pulumi.decodeOptionalInput(
        map['primaryConnectionString'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      secondaryConnectionString: pulumi.decodeOptionalInput(
        map['secondaryConnectionString'],
        pulumi.decodeString,
      ),
    );
  }
}
