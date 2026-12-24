// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_engagementfabric_channel_args_doc}
/// The set of arguments for Channel.
/// {@endtemplate}
/// {@macro pulumi_engagementfabric_channel_args_doc}
class const ChannelArgs({
  /// Account Name
  required final pulumi.Input<String> accountName,

  /// The functions to be enabled for the channel
  final pulumi.Input<List<String>?>? channelFunctions,

  /// Channel Name
  final pulumi.Input<String?>? channelName,

  /// The channel type
  required final pulumi.Input<String> channelType,

  /// The channel credentials
  final pulumi.Input<Map<String, String>?>? credentials,

  /// Resource Group Name
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'channelFunctions': ?channelFunctions,
      'channelName': ?channelName,
      'channelType': channelType,
      'credentials': ?credentials,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      channelFunctions: pulumi.decodeOptionalInput(
        map['channelFunctions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      channelName: pulumi.decodeOptionalInput(
        map['channelName'],
        pulumi.decodeString,
      ),
      channelType: pulumi.decodeInput(map['channelType'], pulumi.decodeString),
      credentials: pulumi.decodeOptionalInput(
        map['credentials'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
