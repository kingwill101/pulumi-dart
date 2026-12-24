// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getPartnerDestination.
class const GetPartnerDestinationResult({
  /// Activation state of the partner destination.
  final String? activationState,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Endpoint Base URL of the partner destination
  final String? endpointBaseUrl,

  /// Endpoint context associated with this partner destination.
  final String? endpointServiceContext,

  /// Expiration time of the partner destination. If this timer expires and the partner destination was never activated,
  /// the partner destination and corresponding channel are deleted.
  final String? expirationTimeIfNotActivatedUtc,

  /// Fully qualified identifier of the resource.
  final String? id,

  /// Location of the resource.
  final String? location,

  /// Context or helpful message that can be used during the approval process.
  final String? messageForActivation,

  /// Name of the resource.
  final String? name,

  /// The immutable Id of the corresponding partner registration.
  final String? partnerRegistrationImmutableId,

  /// Provisioning state of the partner destination.
  final String? provisioningState,

  /// The system metadata relating to the Event Grid resource.
  final SystemDataResponse? systemData,

  /// Tags of the resource.
  final Map<String, String>? tags,

  /// Type of the resource.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activationState': ?activationState,
      'azureApiVersion': ?azureApiVersion,
      'endpointBaseUrl': ?endpointBaseUrl,
      'endpointServiceContext': ?endpointServiceContext,
      'expirationTimeIfNotActivatedUtc': ?expirationTimeIfNotActivatedUtc,
      'id': ?id,
      'location': ?location,
      'messageForActivation': ?messageForActivation,
      'name': ?name,
      'partnerRegistrationImmutableId': ?partnerRegistrationImmutableId,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activationState: pulumi.decodeOptional(
        map['activationState'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      endpointBaseUrl: pulumi.decodeOptional(
        map['endpointBaseUrl'],
        pulumi.decodeString,
      ),
      endpointServiceContext: pulumi.decodeOptional(
        map['endpointServiceContext'],
        pulumi.decodeString,
      ),
      expirationTimeIfNotActivatedUtc: pulumi.decodeOptional(
        map['expirationTimeIfNotActivatedUtc'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      messageForActivation: pulumi.decodeOptional(
        map['messageForActivation'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      partnerRegistrationImmutableId: pulumi.decodeOptional(
        map['partnerRegistrationImmutableId'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
