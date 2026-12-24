// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'partner_topic_info.dart';

/// {@template pulumi_eventgrid_channel_args_doc}
/// The set of arguments for Channel.
/// {@endtemplate}
/// {@macro pulumi_eventgrid_channel_args_doc}
class const ChannelArgs({
  /// Name of the channel.
  final pulumi.Input<String?>? channelName,

  /// The type of the event channel which represents the direction flow of events.
  final pulumi.Input<dynamic>? channelType,

  /// Expiration time of the channel. If this timer expires while the corresponding partner topic is never activated,
  /// the channel and corresponding partner topic are deleted.
  final pulumi.Input<String?>? expirationTimeIfNotActivatedUtc,

  /// Context or helpful message that can be used during the approval process by the subscriber.
  final pulumi.Input<String?>? messageForActivation,

  /// Name of the partner namespace.
  required final pulumi.Input<String> partnerNamespaceName,

  /// This property should be populated when channelType is PartnerTopic and represents information about the partner topic resource corresponding to the channel.
  final pulumi.Input<PartnerTopicInfo?>? partnerTopicInfo,

  /// Provisioning state of the channel.
  final pulumi.Input<dynamic>? provisioningState,

  /// The readiness state of the corresponding partner topic.
  final pulumi.Input<dynamic>? readinessState,

  /// The name of the resource group within the partners subscription.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'channelName': ?channelName,
      'channelType': ?channelType,
      'expirationTimeIfNotActivatedUtc': ?expirationTimeIfNotActivatedUtc,
      'messageForActivation': ?messageForActivation,
      'partnerNamespaceName': partnerNamespaceName,
      'partnerTopicInfo':
          ?pulumi.Input.mapOptionalInputValue<
            PartnerTopicInfo,
            Map<String, dynamic>
          >(partnerTopicInfo, (value) => value.toMap()),
      'provisioningState': ?provisioningState,
      'readinessState': ?readinessState,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      channelName: pulumi.decodeOptionalInput(
        map['channelName'],
        pulumi.decodeString,
      ),
      channelType: pulumi.decodeOptionalInput(
        map['channelType'],
        (value) => value,
      ),
      expirationTimeIfNotActivatedUtc: pulumi.decodeOptionalInput(
        map['expirationTimeIfNotActivatedUtc'],
        pulumi.decodeString,
      ),
      messageForActivation: pulumi.decodeOptionalInput(
        map['messageForActivation'],
        pulumi.decodeString,
      ),
      partnerNamespaceName: pulumi.decodeInput(
        map['partnerNamespaceName'],
        pulumi.decodeString,
      ),
      partnerTopicInfo: pulumi.decodeOptionalObjectInput(
        map['partnerTopicInfo'],
        PartnerTopicInfo.fromMap,
      ),
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        (value) => value,
      ),
      readinessState: pulumi.decodeOptionalInput(
        map['readinessState'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
