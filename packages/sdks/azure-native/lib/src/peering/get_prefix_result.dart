// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'peering_service_prefix_event_response.dart';

/// Result data returned by getPrefix.
class const GetPrefixResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The error message for validation state
  final String? errorMessage,

  /// The list of events for peering service prefix
  final List<PeeringServicePrefixEventResponse>? events,

  /// The ID of the resource.
  final String? id,

  /// The prefix learned type
  final String? learnedType,

  /// The name of the resource.
  final String? name,

  /// The peering service prefix key
  final String? peeringServicePrefixKey,

  /// The prefix from which your traffic originates.
  final String? prefix,

  /// The prefix validation state
  final String? prefixValidationState,

  /// The provisioning state of the resource.
  final String? provisioningState,

  /// The type of the resource.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'errorMessage': ?errorMessage,
      'events': ?switch (events) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            PeeringServicePrefixEventResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'learnedType': ?learnedType,
      'name': ?name,
      'peeringServicePrefixKey': ?peeringServicePrefixKey,
      'prefix': ?prefix,
      'prefixValidationState': ?prefixValidationState,
      'provisioningState': ?provisioningState,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      errorMessage: pulumi.decodeOptional(
        map['errorMessage'],
        pulumi.decodeString,
      ),
      events: pulumi.decodeOptional(
        map['events'],
        (value) => pulumi.decodeObjectList(
          value,
          PeeringServicePrefixEventResponse.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      learnedType: pulumi.decodeOptional(
        map['learnedType'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      peeringServicePrefixKey: pulumi.decodeOptional(
        map['peeringServicePrefixKey'],
        pulumi.decodeString,
      ),
      prefix: pulumi.decodeOptional(map['prefix'], pulumi.decodeString),
      prefixValidationState: pulumi.decodeOptional(
        map['prefixValidationState'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
