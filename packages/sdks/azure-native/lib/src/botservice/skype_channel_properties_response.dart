// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The parameters to provide for the Microsoft Teams channel.
class SkypeChannelPropertiesResponse {
  /// Calling web hook for Skype channel
  final pulumi.Input<String?>? callingWebHook;

  /// Enable calling for Skype channel
  final pulumi.Input<bool?>? enableCalling;

  /// Enable groups for Skype channel
  final pulumi.Input<bool?>? enableGroups;

  /// Enable media cards for Skype channel
  final pulumi.Input<bool?>? enableMediaCards;

  /// Enable messaging for Skype channel
  final pulumi.Input<bool?>? enableMessaging;

  /// Enable screen sharing for Skype channel
  final pulumi.Input<bool?>? enableScreenSharing;

  /// Enable video for Skype channel
  final pulumi.Input<bool?>? enableVideo;

  /// Group mode for Skype channel
  final pulumi.Input<String?>? groupsMode;

  /// Incoming call route for Skype channel
  final pulumi.Input<String?>? incomingCallRoute;

  /// Whether this channel is enabled for the bot
  final pulumi.Input<bool> isEnabled;

  /// Creates a new [SkypeChannelPropertiesResponse].
  /// [callingWebHook] Calling web hook for Skype channel
  /// [enableCalling] Enable calling for Skype channel
  /// [enableGroups] Enable groups for Skype channel
  /// [enableMediaCards] Enable media cards for Skype channel
  /// [enableMessaging] Enable messaging for Skype channel
  /// [enableScreenSharing] Enable screen sharing for Skype channel
  /// [enableVideo] Enable video for Skype channel
  /// [groupsMode] Group mode for Skype channel
  /// [incomingCallRoute] Incoming call route for Skype channel
  /// [isEnabled] Whether this channel is enabled for the bot
  new({
    this.callingWebHook,
    pulumi.Input<bool?>? enableCalling,
    this.enableGroups,
    this.enableMediaCards,
    this.enableMessaging,
    this.enableScreenSharing,
    this.enableVideo,
    this.groupsMode,
    this.incomingCallRoute,
    required this.isEnabled,
  }) : enableCalling = enableCalling ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'callingWebHook': ?callingWebHook,
      'enableCalling': ?enableCalling,
      'enableGroups': ?enableGroups,
      'enableMediaCards': ?enableMediaCards,
      'enableMessaging': ?enableMessaging,
      'enableScreenSharing': ?enableScreenSharing,
      'enableVideo': ?enableVideo,
      'groupsMode': ?groupsMode,
      'incomingCallRoute': ?incomingCallRoute,
      'isEnabled': isEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      callingWebHook: pulumi.decodeOptionalInput(
        map['callingWebHook'],
        pulumi.decodeString,
      ),
      enableCalling: pulumi.decodeOptionalInput(
        map['enableCalling'],
        pulumi.decodeBool,
      ),
      enableGroups: pulumi.decodeOptionalInput(
        map['enableGroups'],
        pulumi.decodeBool,
      ),
      enableMediaCards: pulumi.decodeOptionalInput(
        map['enableMediaCards'],
        pulumi.decodeBool,
      ),
      enableMessaging: pulumi.decodeOptionalInput(
        map['enableMessaging'],
        pulumi.decodeBool,
      ),
      enableScreenSharing: pulumi.decodeOptionalInput(
        map['enableScreenSharing'],
        pulumi.decodeBool,
      ),
      enableVideo: pulumi.decodeOptionalInput(
        map['enableVideo'],
        pulumi.decodeBool,
      ),
      groupsMode: pulumi.decodeOptionalInput(
        map['groupsMode'],
        pulumi.decodeString,
      ),
      incomingCallRoute: pulumi.decodeOptionalInput(
        map['incomingCallRoute'],
        pulumi.decodeString,
      ),
      isEnabled: pulumi.decodeInput(map['isEnabled'], pulumi.decodeBool),
    );
  }
}
