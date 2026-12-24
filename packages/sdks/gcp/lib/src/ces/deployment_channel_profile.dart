// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_channel_profile_persona_property.dart';
import 'deployment_channel_profile_web_widget_config.dart';
import 'deployment_channel_profile_whatsapp_config.dart';

class const DeploymentChannelProfile({
  /// The type of the channel profile.
  /// Possible values:
  /// UNKNOWN
  /// WEB_UI
  /// API
  /// TWILIO
  /// GOOGLE_TELEPHONY_PLATFORM
  /// CONTACT_CENTER_AS_A_SERVICE
  /// FIVE9
  /// CONTACT_CENTER_INTEGRATION
  /// WHATSAPP
  /// INSTAGRAM
  final pulumi.Input<String?>? channelType,

  /// Whether to disable user barge-in control in the conversation.
  /// - **true**: User interruptions are disabled while the agent is speaking.
  /// - **false**: The agent retains automatic control over when the user can
  /// interrupt.
  final pulumi.Input<bool?>? disableBargeInControl,

  /// Whether to disable DTMF (dual-tone multi-frequency).
  final pulumi.Input<bool?>? disableDtmf,

  /// Represents the persona property of a channel.
  /// Structure is documented below.
  final pulumi.Input<DeploymentChannelProfilePersonaProperty?>? personaProperty,

  /// The unique identifier of the channel profile.
  final pulumi.Input<String?>? profileId,

  /// Message for configuration for the web widget.
  /// Structure is documented below.
  final pulumi.Input<DeploymentChannelProfileWebWidgetConfig?>? webWidgetConfig,

  /// Configuration specific to WhatsApp deployments.
  /// Structure is documented below.
  final pulumi.Input<DeploymentChannelProfileWhatsappConfig?>? whatsappConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'channelType': ?channelType,
      'disableBargeInControl': ?disableBargeInControl,
      'disableDtmf': ?disableDtmf,
      'personaProperty':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentChannelProfilePersonaProperty,
            Map<String, dynamic>
          >(personaProperty, (value) => value.toMap()),
      'profileId': ?profileId,
      'webWidgetConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentChannelProfileWebWidgetConfig,
            Map<String, dynamic>
          >(webWidgetConfig, (value) => value.toMap()),
      'whatsappConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentChannelProfileWhatsappConfig,
            Map<String, dynamic>
          >(whatsappConfig, (value) => value.toMap()),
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
      personaProperty: pulumi.decodeOptionalObjectInput(
        map['personaProperty'],
        DeploymentChannelProfilePersonaProperty.fromMap,
      ),
      profileId: pulumi.decodeOptionalInput(
        map['profileId'],
        pulumi.decodeString,
      ),
      webWidgetConfig: pulumi.decodeOptionalObjectInput(
        map['webWidgetConfig'],
        DeploymentChannelProfileWebWidgetConfig.fromMap,
      ),
      whatsappConfig: pulumi.decodeOptionalObjectInput(
        map['whatsappConfig'],
        DeploymentChannelProfileWhatsappConfig.fromMap,
      ),
    );
  }
}
