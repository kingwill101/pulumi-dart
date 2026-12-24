// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'event_type_info_response.dart';
import 'identity_info_response.dart';
import 'system_data_response.dart';

/// Result data returned by getPartnerTopic.
class const GetPartnerTopicResult({
  /// Activation state of the partner topic.
  final String? activationState,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Event Type information from the corresponding event channel.
  final EventTypeInfoResponse? eventTypeInfo,

  /// Expiration time of the partner topic. If this timer expires while the partner topic is still never activated,
  /// the partner topic and corresponding event channel are deleted.
  final String? expirationTimeIfNotActivatedUtc,

  /// Fully qualified identifier of the resource.
  final String? id,

  /// Identity information for the Partner Topic resource.
  final IdentityInfoResponse? identity,

  /// Location of the resource.
  final String? location,

  /// Context or helpful message that can be used during the approval process by the subscriber.
  final String? messageForActivation,

  /// Name of the resource.
  final String? name,

  /// The immutableId of the corresponding partner registration.
  final String? partnerRegistrationImmutableId,

  /// Friendly description about the topic. This can be set by the publisher/partner to show custom description for the customer partner topic.
  /// This will be helpful to remove any ambiguity of the origin of creation of the partner topic for the customer.
  final String? partnerTopicFriendlyDescription,

  /// Provisioning state of the partner topic.
  final String? provisioningState,

  /// Source associated with this partner topic. This represents a unique partner resource.
  final String? source,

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
      'eventTypeInfo': ?eventTypeInfo?.toMap(),
      'expirationTimeIfNotActivatedUtc': ?expirationTimeIfNotActivatedUtc,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'location': ?location,
      'messageForActivation': ?messageForActivation,
      'name': ?name,
      'partnerRegistrationImmutableId': ?partnerRegistrationImmutableId,
      'partnerTopicFriendlyDescription': ?partnerTopicFriendlyDescription,
      'provisioningState': ?provisioningState,
      'source': ?source,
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
      eventTypeInfo: pulumi.decodeNullableObject(
        map['eventTypeInfo'],
        EventTypeInfoResponse.fromMap,
      ),
      expirationTimeIfNotActivatedUtc: pulumi.decodeOptional(
        map['expirationTimeIfNotActivatedUtc'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        IdentityInfoResponse.fromMap,
      ),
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
      partnerTopicFriendlyDescription: pulumi.decodeOptional(
        map['partnerTopicFriendlyDescription'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeOptional(map['source'], pulumi.decodeString),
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
