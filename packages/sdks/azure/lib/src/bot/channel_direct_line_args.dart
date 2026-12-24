// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_direct_line_site.dart';

/// {@template pulumi_bot_channel_direct_line_channel_direct_line_args_doc}
/// The set of arguments for ChannelDirectLine.
/// {@endtemplate}
/// {@macro pulumi_bot_channel_direct_line_channel_direct_line_args_doc}
class const ChannelDirectLineArgs({
  /// The name of the Bot Resource this channel will be associated with. Changing this forces a new resource to be created.
  required final pulumi.Input<String> botName,

  /// The supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The name of the resource group in which to create the Bot Channel. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A site represents a client application that you want to connect to your bot. One or more `site` blocks as defined below.
  required final pulumi.Input<List<ChannelDirectLineSite>> sites,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'botName': botName,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'sites':
          pulumi.Input.mapInputValue<
            List<ChannelDirectLineSite>,
            List<Map<String, dynamic>>
          >(
            sites,
            (value) =>
                pulumi.Input.encodeList<
                  ChannelDirectLineSite,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      botName: pulumi.decodeInput(map['botName'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sites: pulumi.decodeInput(
        map['sites'],
        (value) =>
            pulumi.decodeObjectList(value, ChannelDirectLineSite.fromMap),
      ),
    );
  }
}
