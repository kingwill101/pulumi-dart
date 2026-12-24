// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'event_type_info.dart';
import 'identity_info.dart';

/// {@template pulumi_eventgrid_partner_topic_args_doc}
/// The set of arguments for PartnerTopic.
/// {@endtemplate}
/// {@macro pulumi_eventgrid_partner_topic_args_doc}
class const PartnerTopicArgs({
  /// Activation state of the partner topic.
  final pulumi.Input<dynamic>? activationState,

  /// Event Type information from the corresponding event channel.
  final pulumi.Input<EventTypeInfo?>? eventTypeInfo,

  /// Expiration time of the partner topic. If this timer expires while the partner topic is still never activated,
  /// the partner topic and corresponding event channel are deleted.
  final pulumi.Input<String?>? expirationTimeIfNotActivatedUtc,

  /// Identity information for the Partner Topic resource.
  final pulumi.Input<IdentityInfo?>? identity,

  /// Location of the resource.
  final pulumi.Input<String?>? location,

  /// Context or helpful message that can be used during the approval process by the subscriber.
  final pulumi.Input<String?>? messageForActivation,

  /// The immutableId of the corresponding partner registration.
  final pulumi.Input<String?>? partnerRegistrationImmutableId,

  /// Friendly description about the topic. This can be set by the publisher/partner to show custom description for the customer partner topic.
  /// This will be helpful to remove any ambiguity of the origin of creation of the partner topic for the customer.
  final pulumi.Input<String?>? partnerTopicFriendlyDescription,

  /// Name of the partner topic.
  final pulumi.Input<String?>? partnerTopicName,

  /// The name of the resource group within the user's subscription.
  required final pulumi.Input<String> resourceGroupName,

  /// Source associated with this partner topic. This represents a unique partner resource.
  final pulumi.Input<String?>? source,

  /// Tags of the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activationState': ?activationState,
      'eventTypeInfo':
          ?pulumi.Input.mapOptionalInputValue<
            EventTypeInfo,
            Map<String, dynamic>
          >(eventTypeInfo, (value) => value.toMap()),
      'expirationTimeIfNotActivatedUtc': ?expirationTimeIfNotActivatedUtc,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            IdentityInfo,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'messageForActivation': ?messageForActivation,
      'partnerRegistrationImmutableId': ?partnerRegistrationImmutableId,
      'partnerTopicFriendlyDescription': ?partnerTopicFriendlyDescription,
      'partnerTopicName': ?partnerTopicName,
      'resourceGroupName': resourceGroupName,
      'source': ?source,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activationState: pulumi.decodeOptionalInput(
        map['activationState'],
        (value) => value,
      ),
      eventTypeInfo: pulumi.decodeOptionalObjectInput(
        map['eventTypeInfo'],
        EventTypeInfo.fromMap,
      ),
      expirationTimeIfNotActivatedUtc: pulumi.decodeOptionalInput(
        map['expirationTimeIfNotActivatedUtc'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        IdentityInfo.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      messageForActivation: pulumi.decodeOptionalInput(
        map['messageForActivation'],
        pulumi.decodeString,
      ),
      partnerRegistrationImmutableId: pulumi.decodeOptionalInput(
        map['partnerRegistrationImmutableId'],
        pulumi.decodeString,
      ),
      partnerTopicFriendlyDescription: pulumi.decodeOptionalInput(
        map['partnerTopicFriendlyDescription'],
        pulumi.decodeString,
      ),
      partnerTopicName: pulumi.decodeOptionalInput(
        map['partnerTopicName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
