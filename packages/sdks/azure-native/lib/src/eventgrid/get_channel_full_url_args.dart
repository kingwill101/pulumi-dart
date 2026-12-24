// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_eventgrid_get_channel_full_url_args_doc}
/// Arguments for getChannelFullUrl.
/// {@endtemplate}
/// {@macro pulumi_eventgrid_get_channel_full_url_args_doc}
class const GetChannelFullUrlArgs({
  /// Name of the Channel.
  required final pulumi.Input<String> channelName,

  /// Name of the partner namespace.
  required final pulumi.Input<String> partnerNamespaceName,

  /// The name of the resource group within the partners subscription.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'channelName': channelName,
      'partnerNamespaceName': partnerNamespaceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      channelName: pulumi.decodeInput(map['channelName'], pulumi.decodeString),
      partnerNamespaceName: pulumi.decodeInput(
        map['partnerNamespaceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
