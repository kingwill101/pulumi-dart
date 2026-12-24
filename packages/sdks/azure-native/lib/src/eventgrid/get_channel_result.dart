// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'partner_topic_info_response.dart';
import 'system_data_response.dart';

/// Result data returned by getChannel.
class const GetChannelResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The type of the event channel which represents the direction flow of events.
  final String? channelType,

  /// Expiration time of the channel. If this timer expires while the corresponding partner topic is never activated,
  /// the channel and corresponding partner topic are deleted.
  final String? expirationTimeIfNotActivatedUtc,

  /// Fully qualified identifier of the resource.
  final String? id,

  /// Context or helpful message that can be used during the approval process by the subscriber.
  final String? messageForActivation,

  /// Name of the resource.
  final String? name,

  /// This property should be populated when channelType is PartnerTopic and represents information about the partner topic resource corresponding to the channel.
  final PartnerTopicInfoResponse? partnerTopicInfo,

  /// Provisioning state of the channel.
  final String? provisioningState,

  /// The readiness state of the corresponding partner topic.
  final String? readinessState,

  /// The system metadata relating to the Event Grid resource.
  final SystemDataResponse? systemData,

  /// Type of the resource.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'channelType': ?channelType,
      'expirationTimeIfNotActivatedUtc': ?expirationTimeIfNotActivatedUtc,
      'id': ?id,
      'messageForActivation': ?messageForActivation,
      'name': ?name,
      'partnerTopicInfo': ?partnerTopicInfo?.toMap(),
      'provisioningState': ?provisioningState,
      'readinessState': ?readinessState,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      channelType: pulumi.decodeOptional(
        map['channelType'],
        pulumi.decodeString,
      ),
      expirationTimeIfNotActivatedUtc: pulumi.decodeOptional(
        map['expirationTimeIfNotActivatedUtc'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      messageForActivation: pulumi.decodeOptional(
        map['messageForActivation'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      partnerTopicInfo: pulumi.decodeNullableObject(
        map['partnerTopicInfo'],
        PartnerTopicInfoResponse.fromMap,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      readinessState: pulumi.decodeOptional(
        map['readinessState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
