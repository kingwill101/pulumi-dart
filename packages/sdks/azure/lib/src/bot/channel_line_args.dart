// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_line_line_channel.dart';

/// {@template pulumi_bot_channel_line_channel_line_args_doc}
/// The set of arguments for ChannelLine.
/// {@endtemplate}
/// {@macro pulumi_bot_channel_line_channel_line_args_doc}
class const ChannelLineArgs({
  /// The name of the Bot Resource this channel will be associated with. Changing this forces a new resource to be created.
  required final pulumi.Input<String> botName,

  /// One or more `lineChannel` blocks as defined below.
  required final pulumi.Input<List<ChannelLineLineChannel>> lineChannels,

  /// Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The name of the resource group where the Line Channel should be created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'botName': botName,
      'lineChannels':
          pulumi.Input.mapInputValue<
            List<ChannelLineLineChannel>,
            List<Map<String, dynamic>>
          >(
            lineChannels,
            (value) =>
                pulumi.Input.encodeList<
                  ChannelLineLineChannel,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'location': ?location,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      botName: pulumi.decodeInput(map['botName'], pulumi.decodeString),
      lineChannels: pulumi.decodeInput(
        map['lineChannels'],
        (value) =>
            pulumi.decodeObjectList(value, ChannelLineLineChannel.fromMap),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
