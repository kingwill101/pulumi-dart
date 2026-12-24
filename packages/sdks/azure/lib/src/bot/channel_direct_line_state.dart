// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_direct_line_site.dart';

/// Input properties used for looking up and filtering ChannelDirectLine resources.
class const ChannelDirectLineState({
  /// The name of the Bot Resource this channel will be associated with. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? botName,

  /// The first key for Directline App Service Extension.
  final pulumi.Input<String?>? extensionKey1,

  /// The second key for Directline App Service Extension.
  final pulumi.Input<String?>? extensionKey2,

  /// The supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The name of the resource group in which to create the Bot Channel. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// A site represents a client application that you want to connect to your bot. One or more `site` blocks as defined below.
  final pulumi.Input<List<ChannelDirectLineSite>?>? sites,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'botName': ?botName,
      'extensionKey1': ?extensionKey1,
      'extensionKey2': ?extensionKey2,
      'location': ?location,
      'resourceGroupName': ?resourceGroupName,
      'sites':
          ?pulumi.Input.mapOptionalInputValue<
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
      botName: pulumi.decodeOptionalInput(map['botName'], pulumi.decodeString),
      extensionKey1: pulumi.decodeOptionalInput(
        map['extensionKey1'],
        pulumi.decodeString,
      ),
      extensionKey2: pulumi.decodeOptionalInput(
        map['extensionKey2'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sites: pulumi.decodeOptionalInput(
        map['sites'],
        (value) =>
            pulumi.decodeObjectList(value, ChannelDirectLineSite.fromMap),
      ),
    );
  }
}
