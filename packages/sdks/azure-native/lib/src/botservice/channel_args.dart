import 'package:pulumi/pulumi.dart' as pulumi;

import 'acs_chat_channel.dart';
import 'alexa_channel.dart';
import 'direct_line_channel.dart';
import 'direct_line_speech_channel.dart';
import 'email_channel.dart';
import 'facebook_channel.dart';
import 'kik_channel.dart';
import 'line_channel.dart';
import 'm365_extensions.dart';
import 'ms_teams_channel.dart';
import 'omnichannel.dart';
import 'outlook_channel.dart';
import 'search_assistant.dart';
import 'sku.dart';
import 'skype_channel.dart';
import 'slack_channel.dart';
import 'sms_channel.dart';
import 'telegram_channel.dart';
import 'telephony_channel.dart';
import 'web_chat_channel.dart';

/// {@template pulumi_botservice_channel_args_doc}
/// The set of arguments for Channel.
/// {@endtemplate}
/// {@macro pulumi_botservice_channel_args_doc}
class const ChannelArgs({
  /// The name of the Channel resource.
  final pulumi.Input<String?>? channelName,

  /// Required. Gets or sets the Kind of the resource.
  final pulumi.Input<dynamic>? kind,

  /// Specifies the location of the resource.
  final pulumi.Input<String?>? location,

  /// The set of properties specific to bot channel resource
  final pulumi.Input<dynamic>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Bot resource.
  required final pulumi.Input<String> resourceName,

  /// Gets or sets the SKU of the resource.
  final pulumi.Input<Sku?>? sku,

  /// Contains resource tags defined as key/value pairs.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  /// Typed view of [properties].
  pulumi.Output<ChannelArgsPropertiesUnion?>? get propertiesValue =>
      switch (properties) {
        null => null,
        final input => pulumi.decodeUnionInput<ChannelArgsPropertiesUnion?>(
          input,
          (value) => value == null
              ? null
              : ChannelArgsPropertiesUnion.fromValue(value),
        ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'channelName': ?channelName,
      'kind': ?kind,
      'location': ?location,
      'properties': ?properties,
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
      'sku': ?pulumi.Input.mapOptionalInputValue<Sku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      channelName: pulumi.decodeOptionalInput(
        map['channelName'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], (value) => value),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalObjectInput(map['sku'], Sku.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

/// Typed variants selected by the 'channelName' wire property.
sealed class ChannelArgsPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ChannelArgsPropertiesUnion item => item,
    AcsChatChannel item => ChannelArgsPropertiesUnionAsAcsChatChannel(item),
    AlexaChannel item => ChannelArgsPropertiesUnionAsAlexaChannel(item),
    DirectLineChannel item => ChannelArgsPropertiesUnionAsDirectLineChannel(
      item,
    ),
    DirectLineSpeechChannel item =>
      ChannelArgsPropertiesUnionAsDirectLineSpeechChannel(item),
    EmailChannel item => ChannelArgsPropertiesUnionAsEmailChannel(item),
    FacebookChannel item => ChannelArgsPropertiesUnionAsFacebookChannel(item),
    KikChannel item => ChannelArgsPropertiesUnionAsKikChannel(item),
    LineChannel item => ChannelArgsPropertiesUnionAsLineChannel(item),
    M365Extensions item => ChannelArgsPropertiesUnionAsM365Extensions(item),
    MsTeamsChannel item => ChannelArgsPropertiesUnionAsMsTeamsChannel(item),
    Omnichannel item => ChannelArgsPropertiesUnionAsOmnichannel(item),
    OutlookChannel item => ChannelArgsPropertiesUnionAsOutlookChannel(item),
    SearchAssistant item => ChannelArgsPropertiesUnionAsSearchAssistant(item),
    SkypeChannel item => ChannelArgsPropertiesUnionAsSkypeChannel(item),
    SlackChannel item => ChannelArgsPropertiesUnionAsSlackChannel(item),
    SmsChannel item => ChannelArgsPropertiesUnionAsSmsChannel(item),
    TelegramChannel item => ChannelArgsPropertiesUnionAsTelegramChannel(item),
    TelephonyChannel item => ChannelArgsPropertiesUnionAsTelephonyChannel(item),
    WebChatChannel item => ChannelArgsPropertiesUnionAsWebChatChannel(item),
    Map map => pulumi.decodeObject(map, ChannelArgsPropertiesUnion.fromMap),
    _ => throw FormatException('Invalid ChannelArgsPropertiesUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['channelName']) {
    'AcsChatChannel' => ChannelArgsPropertiesUnionAsAcsChatChannel(
      AcsChatChannel.fromMap(map),
    ),
    'AlexaChannel' => ChannelArgsPropertiesUnionAsAlexaChannel(
      AlexaChannel.fromMap(map),
    ),
    'DirectLineChannel' => ChannelArgsPropertiesUnionAsDirectLineChannel(
      DirectLineChannel.fromMap(map),
    ),
    'DirectLineSpeechChannel' =>
      ChannelArgsPropertiesUnionAsDirectLineSpeechChannel(
        DirectLineSpeechChannel.fromMap(map),
      ),
    'EmailChannel' => ChannelArgsPropertiesUnionAsEmailChannel(
      EmailChannel.fromMap(map),
    ),
    'FacebookChannel' => ChannelArgsPropertiesUnionAsFacebookChannel(
      FacebookChannel.fromMap(map),
    ),
    'KikChannel' => ChannelArgsPropertiesUnionAsKikChannel(
      KikChannel.fromMap(map),
    ),
    'LineChannel' => ChannelArgsPropertiesUnionAsLineChannel(
      LineChannel.fromMap(map),
    ),
    'M365Extensions' => ChannelArgsPropertiesUnionAsM365Extensions(
      M365Extensions.fromMap(map),
    ),
    'MsTeamsChannel' => ChannelArgsPropertiesUnionAsMsTeamsChannel(
      MsTeamsChannel.fromMap(map),
    ),
    'Omnichannel' => ChannelArgsPropertiesUnionAsOmnichannel(
      Omnichannel.fromMap(map),
    ),
    'OutlookChannel' => ChannelArgsPropertiesUnionAsOutlookChannel(
      OutlookChannel.fromMap(map),
    ),
    'SearchAssistant' => ChannelArgsPropertiesUnionAsSearchAssistant(
      SearchAssistant.fromMap(map),
    ),
    'SkypeChannel' => ChannelArgsPropertiesUnionAsSkypeChannel(
      SkypeChannel.fromMap(map),
    ),
    'SlackChannel' => ChannelArgsPropertiesUnionAsSlackChannel(
      SlackChannel.fromMap(map),
    ),
    'SmsChannel' => ChannelArgsPropertiesUnionAsSmsChannel(
      SmsChannel.fromMap(map),
    ),
    'TelegramChannel' => ChannelArgsPropertiesUnionAsTelegramChannel(
      TelegramChannel.fromMap(map),
    ),
    'TelephonyChannel' => ChannelArgsPropertiesUnionAsTelephonyChannel(
      TelephonyChannel.fromMap(map),
    ),
    'WebChatChannel' => ChannelArgsPropertiesUnionAsWebChatChannel(
      WebChatChannel.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown ChannelArgsPropertiesUnion discriminator',
    ),
  };
}

final class const ChannelArgsPropertiesUnionAsAcsChatChannel(
  final AcsChatChannel value,
) extends ChannelArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'AcsChatChannel',
    ...value.toMap(),
  };
}

final class const ChannelArgsPropertiesUnionAsAlexaChannel(
  final AlexaChannel value,
) extends ChannelArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'AlexaChannel',
    ...value.toMap(),
  };
}

final class const ChannelArgsPropertiesUnionAsDirectLineChannel(
  final DirectLineChannel value,
) extends ChannelArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'DirectLineChannel',
    ...value.toMap(),
  };
}

final class const ChannelArgsPropertiesUnionAsDirectLineSpeechChannel(
  final DirectLineSpeechChannel value,
) extends ChannelArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'DirectLineSpeechChannel',
    ...value.toMap(),
  };
}

final class const ChannelArgsPropertiesUnionAsEmailChannel(
  final EmailChannel value,
) extends ChannelArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'EmailChannel',
    ...value.toMap(),
  };
}

final class const ChannelArgsPropertiesUnionAsFacebookChannel(
  final FacebookChannel value,
) extends ChannelArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'FacebookChannel',
    ...value.toMap(),
  };
}

final class const ChannelArgsPropertiesUnionAsKikChannel(final KikChannel value)
    extends ChannelArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'KikChannel',
    ...value.toMap(),
  };
}

final class const ChannelArgsPropertiesUnionAsLineChannel(
  final LineChannel value,
) extends ChannelArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'LineChannel',
    ...value.toMap(),
  };
}

final class const ChannelArgsPropertiesUnionAsM365Extensions(
  final M365Extensions value,
) extends ChannelArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'M365Extensions',
    ...value.toMap(),
  };
}

final class const ChannelArgsPropertiesUnionAsMsTeamsChannel(
  final MsTeamsChannel value,
) extends ChannelArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'MsTeamsChannel',
    ...value.toMap(),
  };
}

final class const ChannelArgsPropertiesUnionAsOmnichannel(
  final Omnichannel value,
) extends ChannelArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'Omnichannel',
    ...value.toMap(),
  };
}

final class const ChannelArgsPropertiesUnionAsOutlookChannel(
  final OutlookChannel value,
) extends ChannelArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'OutlookChannel',
    ...value.toMap(),
  };
}

final class const ChannelArgsPropertiesUnionAsSearchAssistant(
  final SearchAssistant value,
) extends ChannelArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'SearchAssistant',
    ...value.toMap(),
  };
}

final class const ChannelArgsPropertiesUnionAsSkypeChannel(
  final SkypeChannel value,
) extends ChannelArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'SkypeChannel',
    ...value.toMap(),
  };
}

final class const ChannelArgsPropertiesUnionAsSlackChannel(
  final SlackChannel value,
) extends ChannelArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'SlackChannel',
    ...value.toMap(),
  };
}

final class const ChannelArgsPropertiesUnionAsSmsChannel(final SmsChannel value)
    extends ChannelArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'SmsChannel',
    ...value.toMap(),
  };
}

final class const ChannelArgsPropertiesUnionAsTelegramChannel(
  final TelegramChannel value,
) extends ChannelArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'TelegramChannel',
    ...value.toMap(),
  };
}

final class const ChannelArgsPropertiesUnionAsTelephonyChannel(
  final TelephonyChannel value,
) extends ChannelArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'TelephonyChannel',
    ...value.toMap(),
  };
}

final class const ChannelArgsPropertiesUnionAsWebChatChannel(
  final WebChatChannel value,
) extends ChannelArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'WebChatChannel',
    ...value.toMap(),
  };
}
