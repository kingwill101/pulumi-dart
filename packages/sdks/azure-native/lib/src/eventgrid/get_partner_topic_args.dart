// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_eventgrid_get_partner_topic_args_doc}
/// Arguments for getPartnerTopic.
/// {@endtemplate}
/// {@macro pulumi_eventgrid_get_partner_topic_args_doc}
class const GetPartnerTopicArgs({
  /// Name of the partner topic.
  required final pulumi.Input<String> partnerTopicName,

  /// The name of the resource group within the user's subscription.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'partnerTopicName': partnerTopicName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      partnerTopicName: pulumi.decodeInput(
        map['partnerTopicName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
