// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// EngagementFabric channel description
class const ChannelTypeDescriptionResponse({
  /// Text description for the channel
  final pulumi.Input<String?>? channelDescription,

  /// All the available functions for the channel
  final pulumi.Input<List<String>?>? channelFunctions,

  /// Channel type
  final pulumi.Input<String?>? channelType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'channelDescription': ?channelDescription,
      'channelFunctions': ?channelFunctions,
      'channelType': ?channelType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      channelDescription: pulumi.decodeOptionalInput(
        map['channelDescription'],
        pulumi.decodeString,
      ),
      channelFunctions: pulumi.decodeOptionalInput(
        map['channelFunctions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      channelType: pulumi.decodeOptionalInput(
        map['channelType'],
        pulumi.decodeString,
      ),
    );
  }
}
