// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_version_snapshot_app_default_channel_profile_persona_property.dart';
import 'app_version_snapshot_app_default_channel_profile_web_widget_config.dart';
import 'app_version_snapshot_app_default_channel_profile_whatsapp_config.dart';

class const AppVersionSnapshotAppDefaultChannelProfile({
  /// (Output)
  /// The type of the channel profile.
  /// Possible values:
  /// UNKNOWN
  /// WEB_UI
  /// API
  /// TWILIO
  /// GOOGLE_TELEPHONY_PLATFORM
  /// CONTACT_CENTER_AS_A_SERVICE
  final pulumi.Input<String?>? channelType,

  /// (Output)
  /// Whether to disable user barge-in in the conversation.
  /// - true: User interruptions are disabled while the agent is speaking.
  /// - false: The agent retains automatic control over when the user can interrupt.
  final pulumi.Input<bool?>? disableBargeInControl,

  /// (Output)
  /// Whether to disable DTMF (dual-tone multi-frequency).
  final pulumi.Input<bool?>? disableDtmf,

  /// (Output)
  /// Represents the persona property of a channel.
  /// Structure is documented below.
  final pulumi.Input<
    List<AppVersionSnapshotAppDefaultChannelProfilePersonaProperty>?
  >?
  personaProperties,

  /// (Output)
  /// The unique identifier of the channel profile.
  final pulumi.Input<String?>? profileId,

  /// (Output)
  /// Message for configuration for the web widget.
  /// Structure is documented below.
  final pulumi.Input<
    List<AppVersionSnapshotAppDefaultChannelProfileWebWidgetConfig>?
  >?
  webWidgetConfigs,

  /// (Output)
  /// Configuration specific to WhatsApp deployments.
  /// Structure is documented below.
  final pulumi.Input<
    List<AppVersionSnapshotAppDefaultChannelProfileWhatsappConfig>?
  >?
  whatsappConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'channelType': ?channelType,
      'disableBargeInControl': ?disableBargeInControl,
      'disableDtmf': ?disableDtmf,
      'personaProperties':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppVersionSnapshotAppDefaultChannelProfilePersonaProperty>,
            List<Map<String, dynamic>>
          >(
            personaProperties,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotAppDefaultChannelProfilePersonaProperty,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'profileId': ?profileId,
      'webWidgetConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppVersionSnapshotAppDefaultChannelProfileWebWidgetConfig>,
            List<Map<String, dynamic>>
          >(
            webWidgetConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotAppDefaultChannelProfileWebWidgetConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'whatsappConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppVersionSnapshotAppDefaultChannelProfileWhatsappConfig>,
            List<Map<String, dynamic>>
          >(
            whatsappConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotAppDefaultChannelProfileWhatsappConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      channelType: pulumi.decodeOptionalInput(
        map['channelType'],
        pulumi.decodeString,
      ),
      disableBargeInControl: pulumi.decodeOptionalInput(
        map['disableBargeInControl'],
        pulumi.decodeBool,
      ),
      disableDtmf: pulumi.decodeOptionalInput(
        map['disableDtmf'],
        pulumi.decodeBool,
      ),
      personaProperties: pulumi.decodeOptionalInput(
        map['personaProperties'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotAppDefaultChannelProfilePersonaProperty.fromMap,
        ),
      ),
      profileId: pulumi.decodeOptionalInput(
        map['profileId'],
        pulumi.decodeString,
      ),
      webWidgetConfigs: pulumi.decodeOptionalInput(
        map['webWidgetConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotAppDefaultChannelProfileWebWidgetConfig.fromMap,
        ),
      ),
      whatsappConfigs: pulumi.decodeOptionalInput(
        map['whatsappConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotAppDefaultChannelProfileWhatsappConfig.fromMap,
        ),
      ),
    );
  }
}
