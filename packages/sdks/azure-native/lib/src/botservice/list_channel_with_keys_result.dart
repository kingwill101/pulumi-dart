import 'package:pulumi/pulumi.dart' as pulumi;

import 'acs_chat_channel_response.dart';
import 'alexa_channel_response.dart';
import 'channel_settings_response.dart';
import 'direct_line_channel_response.dart';
import 'direct_line_speech_channel_response.dart';
import 'email_channel_response.dart';
import 'facebook_channel_response.dart';
import 'kik_channel_response.dart';
import 'line_channel_response.dart';
import 'm365_extensions_response.dart';
import 'ms_teams_channel_response.dart';
import 'omnichannel_response.dart';
import 'outlook_channel_response.dart';
import 'search_assistant_response.dart';
import 'sku_response.dart';
import 'skype_channel_response.dart';
import 'slack_channel_response.dart';
import 'sms_channel_response.dart';
import 'system_data_response.dart';
import 'telegram_channel_response.dart';
import 'telephony_channel_response.dart';
import 'web_chat_channel_response.dart';

/// Result data returned by listChannelWithKeys.
class const ListChannelWithKeysResult({
  /// Changed time of the resource
  final String? changedTime,

  /// Entity tag of the resource
  final String? entityTag,

  /// Entity Tag.
  final String? etag,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// Required. Gets or sets the Kind of the resource.
  final String? kind,

  /// Specifies the location of the resource.
  final String? location,

  /// The name of the resource
  final String? name,

  /// The set of properties specific to bot channel resource
  final dynamic properties,

  /// Provisioning state of the resource
  final String? provisioningState,

  /// The set of properties specific to bot channel resource
  final dynamic resource,

  /// Channel settings
  final ChannelSettingsResponse? setting,

  /// Gets or sets the SKU of the resource.
  final SkuResponse? sku,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Contains resource tags defined as key/value pairs.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Entity zones
  final List<String>? zones,
}) {
  /// Typed view of [properties].
  ListChannelWithKeysResultPropertiesUnion? get propertiesValue =>
      pulumi.decodeOptional(
        properties,
        ListChannelWithKeysResultPropertiesUnion.fromValue,
      );

  /// Typed view of [resource].
  ListChannelWithKeysResultResourceUnion? get resourceValue =>
      pulumi.decodeOptional(
        resource,
        ListChannelWithKeysResultResourceUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'changedTime': ?changedTime,
      'entityTag': ?entityTag,
      'etag': ?etag,
      'id': ?id,
      'kind': ?kind,
      'location': ?location,
      'name': ?name,
      'properties': ?properties,
      'provisioningState': ?provisioningState,
      'resource': ?resource,
      'setting': ?setting?.toMap(),
      'sku': ?sku?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      changedTime: pulumi.decodeOptional(
        map['changedTime'],
        pulumi.decodeString,
      ),
      entityTag: pulumi.decodeOptional(map['entityTag'], pulumi.decodeString),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptional(map['properties'], (value) => value),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resource: pulumi.decodeOptional(map['resource'], (value) => value),
      setting: pulumi.decodeNullableObject(
        map['setting'],
        ChannelSettingsResponse.fromMap,
      ),
      sku: pulumi.decodeNullableObject(map['sku'], SkuResponse.fromMap),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      zones: pulumi.decodeOptional(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

/// Typed variants selected by the 'channelName' wire property.
sealed class ListChannelWithKeysResultPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ListChannelWithKeysResultPropertiesUnion item => item,
    AcsChatChannelResponse item =>
      ListChannelWithKeysResultPropertiesUnionAsAcsChatChannelResponse(item),
    AlexaChannelResponse item =>
      ListChannelWithKeysResultPropertiesUnionAsAlexaChannelResponse(item),
    DirectLineChannelResponse item =>
      ListChannelWithKeysResultPropertiesUnionAsDirectLineChannelResponse(item),
    DirectLineSpeechChannelResponse item =>
      ListChannelWithKeysResultPropertiesUnionAsDirectLineSpeechChannelResponse(
        item,
      ),
    EmailChannelResponse item =>
      ListChannelWithKeysResultPropertiesUnionAsEmailChannelResponse(item),
    FacebookChannelResponse item =>
      ListChannelWithKeysResultPropertiesUnionAsFacebookChannelResponse(item),
    KikChannelResponse item =>
      ListChannelWithKeysResultPropertiesUnionAsKikChannelResponse(item),
    LineChannelResponse item =>
      ListChannelWithKeysResultPropertiesUnionAsLineChannelResponse(item),
    M365ExtensionsResponse item =>
      ListChannelWithKeysResultPropertiesUnionAsM365ExtensionsResponse(item),
    MsTeamsChannelResponse item =>
      ListChannelWithKeysResultPropertiesUnionAsMsTeamsChannelResponse(item),
    OmnichannelResponse item =>
      ListChannelWithKeysResultPropertiesUnionAsOmnichannelResponse(item),
    OutlookChannelResponse item =>
      ListChannelWithKeysResultPropertiesUnionAsOutlookChannelResponse(item),
    SearchAssistantResponse item =>
      ListChannelWithKeysResultPropertiesUnionAsSearchAssistantResponse(item),
    SkypeChannelResponse item =>
      ListChannelWithKeysResultPropertiesUnionAsSkypeChannelResponse(item),
    SlackChannelResponse item =>
      ListChannelWithKeysResultPropertiesUnionAsSlackChannelResponse(item),
    SmsChannelResponse item =>
      ListChannelWithKeysResultPropertiesUnionAsSmsChannelResponse(item),
    TelegramChannelResponse item =>
      ListChannelWithKeysResultPropertiesUnionAsTelegramChannelResponse(item),
    TelephonyChannelResponse item =>
      ListChannelWithKeysResultPropertiesUnionAsTelephonyChannelResponse(item),
    WebChatChannelResponse item =>
      ListChannelWithKeysResultPropertiesUnionAsWebChatChannelResponse(item),
    Map map => pulumi.decodeObject(
      map,
      ListChannelWithKeysResultPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ListChannelWithKeysResultPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['channelName']) {
    'AcsChatChannel' =>
      ListChannelWithKeysResultPropertiesUnionAsAcsChatChannelResponse(
        AcsChatChannelResponse.fromMap(map),
      ),
    'AlexaChannel' =>
      ListChannelWithKeysResultPropertiesUnionAsAlexaChannelResponse(
        AlexaChannelResponse.fromMap(map),
      ),
    'DirectLineChannel' =>
      ListChannelWithKeysResultPropertiesUnionAsDirectLineChannelResponse(
        DirectLineChannelResponse.fromMap(map),
      ),
    'DirectLineSpeechChannel' =>
      ListChannelWithKeysResultPropertiesUnionAsDirectLineSpeechChannelResponse(
        DirectLineSpeechChannelResponse.fromMap(map),
      ),
    'EmailChannel' =>
      ListChannelWithKeysResultPropertiesUnionAsEmailChannelResponse(
        EmailChannelResponse.fromMap(map),
      ),
    'FacebookChannel' =>
      ListChannelWithKeysResultPropertiesUnionAsFacebookChannelResponse(
        FacebookChannelResponse.fromMap(map),
      ),
    'KikChannel' =>
      ListChannelWithKeysResultPropertiesUnionAsKikChannelResponse(
        KikChannelResponse.fromMap(map),
      ),
    'LineChannel' =>
      ListChannelWithKeysResultPropertiesUnionAsLineChannelResponse(
        LineChannelResponse.fromMap(map),
      ),
    'M365Extensions' =>
      ListChannelWithKeysResultPropertiesUnionAsM365ExtensionsResponse(
        M365ExtensionsResponse.fromMap(map),
      ),
    'MsTeamsChannel' =>
      ListChannelWithKeysResultPropertiesUnionAsMsTeamsChannelResponse(
        MsTeamsChannelResponse.fromMap(map),
      ),
    'Omnichannel' =>
      ListChannelWithKeysResultPropertiesUnionAsOmnichannelResponse(
        OmnichannelResponse.fromMap(map),
      ),
    'OutlookChannel' =>
      ListChannelWithKeysResultPropertiesUnionAsOutlookChannelResponse(
        OutlookChannelResponse.fromMap(map),
      ),
    'SearchAssistant' =>
      ListChannelWithKeysResultPropertiesUnionAsSearchAssistantResponse(
        SearchAssistantResponse.fromMap(map),
      ),
    'SkypeChannel' =>
      ListChannelWithKeysResultPropertiesUnionAsSkypeChannelResponse(
        SkypeChannelResponse.fromMap(map),
      ),
    'SlackChannel' =>
      ListChannelWithKeysResultPropertiesUnionAsSlackChannelResponse(
        SlackChannelResponse.fromMap(map),
      ),
    'SmsChannel' =>
      ListChannelWithKeysResultPropertiesUnionAsSmsChannelResponse(
        SmsChannelResponse.fromMap(map),
      ),
    'TelegramChannel' =>
      ListChannelWithKeysResultPropertiesUnionAsTelegramChannelResponse(
        TelegramChannelResponse.fromMap(map),
      ),
    'TelephonyChannel' =>
      ListChannelWithKeysResultPropertiesUnionAsTelephonyChannelResponse(
        TelephonyChannelResponse.fromMap(map),
      ),
    'WebChatChannel' =>
      ListChannelWithKeysResultPropertiesUnionAsWebChatChannelResponse(
        WebChatChannelResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ListChannelWithKeysResultPropertiesUnion discriminator',
    ),
  };
}

final class const ListChannelWithKeysResultPropertiesUnionAsAcsChatChannelResponse(
  final AcsChatChannelResponse value,
) extends ListChannelWithKeysResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'AcsChatChannel',
    ...value.toMap(),
  };
}

final class const ListChannelWithKeysResultPropertiesUnionAsAlexaChannelResponse(
  final AlexaChannelResponse value,
) extends ListChannelWithKeysResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'AlexaChannel',
    ...value.toMap(),
  };
}

final class const ListChannelWithKeysResultPropertiesUnionAsDirectLineChannelResponse(
  final DirectLineChannelResponse value,
) extends ListChannelWithKeysResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'DirectLineChannel',
    ...value.toMap(),
  };
}

final class const ListChannelWithKeysResultPropertiesUnionAsDirectLineSpeechChannelResponse(
  final DirectLineSpeechChannelResponse value,
) extends ListChannelWithKeysResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'DirectLineSpeechChannel',
    ...value.toMap(),
  };
}

final class const ListChannelWithKeysResultPropertiesUnionAsEmailChannelResponse(
  final EmailChannelResponse value,
) extends ListChannelWithKeysResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'EmailChannel',
    ...value.toMap(),
  };
}

final class const ListChannelWithKeysResultPropertiesUnionAsFacebookChannelResponse(
  final FacebookChannelResponse value,
) extends ListChannelWithKeysResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'FacebookChannel',
    ...value.toMap(),
  };
}

final class const ListChannelWithKeysResultPropertiesUnionAsKikChannelResponse(
  final KikChannelResponse value,
) extends ListChannelWithKeysResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'KikChannel',
    ...value.toMap(),
  };
}

final class const ListChannelWithKeysResultPropertiesUnionAsLineChannelResponse(
  final LineChannelResponse value,
) extends ListChannelWithKeysResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'LineChannel',
    ...value.toMap(),
  };
}

final class const ListChannelWithKeysResultPropertiesUnionAsM365ExtensionsResponse(
  final M365ExtensionsResponse value,
) extends ListChannelWithKeysResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'M365Extensions',
    ...value.toMap(),
  };
}

final class const ListChannelWithKeysResultPropertiesUnionAsMsTeamsChannelResponse(
  final MsTeamsChannelResponse value,
) extends ListChannelWithKeysResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'MsTeamsChannel',
    ...value.toMap(),
  };
}

final class const ListChannelWithKeysResultPropertiesUnionAsOmnichannelResponse(
  final OmnichannelResponse value,
) extends ListChannelWithKeysResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'Omnichannel',
    ...value.toMap(),
  };
}

final class const ListChannelWithKeysResultPropertiesUnionAsOutlookChannelResponse(
  final OutlookChannelResponse value,
) extends ListChannelWithKeysResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'OutlookChannel',
    ...value.toMap(),
  };
}

final class const ListChannelWithKeysResultPropertiesUnionAsSearchAssistantResponse(
  final SearchAssistantResponse value,
) extends ListChannelWithKeysResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'SearchAssistant',
    ...value.toMap(),
  };
}

final class const ListChannelWithKeysResultPropertiesUnionAsSkypeChannelResponse(
  final SkypeChannelResponse value,
) extends ListChannelWithKeysResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'SkypeChannel',
    ...value.toMap(),
  };
}

final class const ListChannelWithKeysResultPropertiesUnionAsSlackChannelResponse(
  final SlackChannelResponse value,
) extends ListChannelWithKeysResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'SlackChannel',
    ...value.toMap(),
  };
}

final class const ListChannelWithKeysResultPropertiesUnionAsSmsChannelResponse(
  final SmsChannelResponse value,
) extends ListChannelWithKeysResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'SmsChannel',
    ...value.toMap(),
  };
}

final class const ListChannelWithKeysResultPropertiesUnionAsTelegramChannelResponse(
  final TelegramChannelResponse value,
) extends ListChannelWithKeysResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'TelegramChannel',
    ...value.toMap(),
  };
}

final class const ListChannelWithKeysResultPropertiesUnionAsTelephonyChannelResponse(
  final TelephonyChannelResponse value,
) extends ListChannelWithKeysResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'TelephonyChannel',
    ...value.toMap(),
  };
}

final class const ListChannelWithKeysResultPropertiesUnionAsWebChatChannelResponse(
  final WebChatChannelResponse value,
) extends ListChannelWithKeysResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'WebChatChannel',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'channelName' wire property.
sealed class ListChannelWithKeysResultResourceUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ListChannelWithKeysResultResourceUnion item => item,
    AcsChatChannelResponse item =>
      ListChannelWithKeysResultResourceUnionAsAcsChatChannelResponse(item),
    AlexaChannelResponse item =>
      ListChannelWithKeysResultResourceUnionAsAlexaChannelResponse(item),
    DirectLineChannelResponse item =>
      ListChannelWithKeysResultResourceUnionAsDirectLineChannelResponse(item),
    DirectLineSpeechChannelResponse item =>
      ListChannelWithKeysResultResourceUnionAsDirectLineSpeechChannelResponse(
        item,
      ),
    EmailChannelResponse item =>
      ListChannelWithKeysResultResourceUnionAsEmailChannelResponse(item),
    FacebookChannelResponse item =>
      ListChannelWithKeysResultResourceUnionAsFacebookChannelResponse(item),
    KikChannelResponse item =>
      ListChannelWithKeysResultResourceUnionAsKikChannelResponse(item),
    LineChannelResponse item =>
      ListChannelWithKeysResultResourceUnionAsLineChannelResponse(item),
    M365ExtensionsResponse item =>
      ListChannelWithKeysResultResourceUnionAsM365ExtensionsResponse(item),
    MsTeamsChannelResponse item =>
      ListChannelWithKeysResultResourceUnionAsMsTeamsChannelResponse(item),
    OmnichannelResponse item =>
      ListChannelWithKeysResultResourceUnionAsOmnichannelResponse(item),
    OutlookChannelResponse item =>
      ListChannelWithKeysResultResourceUnionAsOutlookChannelResponse(item),
    SearchAssistantResponse item =>
      ListChannelWithKeysResultResourceUnionAsSearchAssistantResponse(item),
    SkypeChannelResponse item =>
      ListChannelWithKeysResultResourceUnionAsSkypeChannelResponse(item),
    SlackChannelResponse item =>
      ListChannelWithKeysResultResourceUnionAsSlackChannelResponse(item),
    SmsChannelResponse item =>
      ListChannelWithKeysResultResourceUnionAsSmsChannelResponse(item),
    TelegramChannelResponse item =>
      ListChannelWithKeysResultResourceUnionAsTelegramChannelResponse(item),
    TelephonyChannelResponse item =>
      ListChannelWithKeysResultResourceUnionAsTelephonyChannelResponse(item),
    WebChatChannelResponse item =>
      ListChannelWithKeysResultResourceUnionAsWebChatChannelResponse(item),
    Map map => pulumi.decodeObject(
      map,
      ListChannelWithKeysResultResourceUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ListChannelWithKeysResultResourceUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['channelName']) {
    'AcsChatChannel' =>
      ListChannelWithKeysResultResourceUnionAsAcsChatChannelResponse(
        AcsChatChannelResponse.fromMap(map),
      ),
    'AlexaChannel' =>
      ListChannelWithKeysResultResourceUnionAsAlexaChannelResponse(
        AlexaChannelResponse.fromMap(map),
      ),
    'DirectLineChannel' =>
      ListChannelWithKeysResultResourceUnionAsDirectLineChannelResponse(
        DirectLineChannelResponse.fromMap(map),
      ),
    'DirectLineSpeechChannel' =>
      ListChannelWithKeysResultResourceUnionAsDirectLineSpeechChannelResponse(
        DirectLineSpeechChannelResponse.fromMap(map),
      ),
    'EmailChannel' =>
      ListChannelWithKeysResultResourceUnionAsEmailChannelResponse(
        EmailChannelResponse.fromMap(map),
      ),
    'FacebookChannel' =>
      ListChannelWithKeysResultResourceUnionAsFacebookChannelResponse(
        FacebookChannelResponse.fromMap(map),
      ),
    'KikChannel' => ListChannelWithKeysResultResourceUnionAsKikChannelResponse(
      KikChannelResponse.fromMap(map),
    ),
    'LineChannel' =>
      ListChannelWithKeysResultResourceUnionAsLineChannelResponse(
        LineChannelResponse.fromMap(map),
      ),
    'M365Extensions' =>
      ListChannelWithKeysResultResourceUnionAsM365ExtensionsResponse(
        M365ExtensionsResponse.fromMap(map),
      ),
    'MsTeamsChannel' =>
      ListChannelWithKeysResultResourceUnionAsMsTeamsChannelResponse(
        MsTeamsChannelResponse.fromMap(map),
      ),
    'Omnichannel' =>
      ListChannelWithKeysResultResourceUnionAsOmnichannelResponse(
        OmnichannelResponse.fromMap(map),
      ),
    'OutlookChannel' =>
      ListChannelWithKeysResultResourceUnionAsOutlookChannelResponse(
        OutlookChannelResponse.fromMap(map),
      ),
    'SearchAssistant' =>
      ListChannelWithKeysResultResourceUnionAsSearchAssistantResponse(
        SearchAssistantResponse.fromMap(map),
      ),
    'SkypeChannel' =>
      ListChannelWithKeysResultResourceUnionAsSkypeChannelResponse(
        SkypeChannelResponse.fromMap(map),
      ),
    'SlackChannel' =>
      ListChannelWithKeysResultResourceUnionAsSlackChannelResponse(
        SlackChannelResponse.fromMap(map),
      ),
    'SmsChannel' => ListChannelWithKeysResultResourceUnionAsSmsChannelResponse(
      SmsChannelResponse.fromMap(map),
    ),
    'TelegramChannel' =>
      ListChannelWithKeysResultResourceUnionAsTelegramChannelResponse(
        TelegramChannelResponse.fromMap(map),
      ),
    'TelephonyChannel' =>
      ListChannelWithKeysResultResourceUnionAsTelephonyChannelResponse(
        TelephonyChannelResponse.fromMap(map),
      ),
    'WebChatChannel' =>
      ListChannelWithKeysResultResourceUnionAsWebChatChannelResponse(
        WebChatChannelResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ListChannelWithKeysResultResourceUnion discriminator',
    ),
  };
}

final class const ListChannelWithKeysResultResourceUnionAsAcsChatChannelResponse(
  final AcsChatChannelResponse value,
) extends ListChannelWithKeysResultResourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'AcsChatChannel',
    ...value.toMap(),
  };
}

final class const ListChannelWithKeysResultResourceUnionAsAlexaChannelResponse(
  final AlexaChannelResponse value,
) extends ListChannelWithKeysResultResourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'AlexaChannel',
    ...value.toMap(),
  };
}

final class const ListChannelWithKeysResultResourceUnionAsDirectLineChannelResponse(
  final DirectLineChannelResponse value,
) extends ListChannelWithKeysResultResourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'DirectLineChannel',
    ...value.toMap(),
  };
}

final class const ListChannelWithKeysResultResourceUnionAsDirectLineSpeechChannelResponse(
  final DirectLineSpeechChannelResponse value,
) extends ListChannelWithKeysResultResourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'DirectLineSpeechChannel',
    ...value.toMap(),
  };
}

final class const ListChannelWithKeysResultResourceUnionAsEmailChannelResponse(
  final EmailChannelResponse value,
) extends ListChannelWithKeysResultResourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'EmailChannel',
    ...value.toMap(),
  };
}

final class const ListChannelWithKeysResultResourceUnionAsFacebookChannelResponse(
  final FacebookChannelResponse value,
) extends ListChannelWithKeysResultResourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'FacebookChannel',
    ...value.toMap(),
  };
}

final class const ListChannelWithKeysResultResourceUnionAsKikChannelResponse(
  final KikChannelResponse value,
) extends ListChannelWithKeysResultResourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'KikChannel',
    ...value.toMap(),
  };
}

final class const ListChannelWithKeysResultResourceUnionAsLineChannelResponse(
  final LineChannelResponse value,
) extends ListChannelWithKeysResultResourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'LineChannel',
    ...value.toMap(),
  };
}

final class const ListChannelWithKeysResultResourceUnionAsM365ExtensionsResponse(
  final M365ExtensionsResponse value,
) extends ListChannelWithKeysResultResourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'M365Extensions',
    ...value.toMap(),
  };
}

final class const ListChannelWithKeysResultResourceUnionAsMsTeamsChannelResponse(
  final MsTeamsChannelResponse value,
) extends ListChannelWithKeysResultResourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'MsTeamsChannel',
    ...value.toMap(),
  };
}

final class const ListChannelWithKeysResultResourceUnionAsOmnichannelResponse(
  final OmnichannelResponse value,
) extends ListChannelWithKeysResultResourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'Omnichannel',
    ...value.toMap(),
  };
}

final class const ListChannelWithKeysResultResourceUnionAsOutlookChannelResponse(
  final OutlookChannelResponse value,
) extends ListChannelWithKeysResultResourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'OutlookChannel',
    ...value.toMap(),
  };
}

final class const ListChannelWithKeysResultResourceUnionAsSearchAssistantResponse(
  final SearchAssistantResponse value,
) extends ListChannelWithKeysResultResourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'SearchAssistant',
    ...value.toMap(),
  };
}

final class const ListChannelWithKeysResultResourceUnionAsSkypeChannelResponse(
  final SkypeChannelResponse value,
) extends ListChannelWithKeysResultResourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'SkypeChannel',
    ...value.toMap(),
  };
}

final class const ListChannelWithKeysResultResourceUnionAsSlackChannelResponse(
  final SlackChannelResponse value,
) extends ListChannelWithKeysResultResourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'SlackChannel',
    ...value.toMap(),
  };
}

final class const ListChannelWithKeysResultResourceUnionAsSmsChannelResponse(
  final SmsChannelResponse value,
) extends ListChannelWithKeysResultResourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'SmsChannel',
    ...value.toMap(),
  };
}

final class const ListChannelWithKeysResultResourceUnionAsTelegramChannelResponse(
  final TelegramChannelResponse value,
) extends ListChannelWithKeysResultResourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'TelegramChannel',
    ...value.toMap(),
  };
}

final class const ListChannelWithKeysResultResourceUnionAsTelephonyChannelResponse(
  final TelephonyChannelResponse value,
) extends ListChannelWithKeysResultResourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'TelephonyChannel',
    ...value.toMap(),
  };
}

final class const ListChannelWithKeysResultResourceUnionAsWebChatChannelResponse(
  final WebChatChannelResponse value,
) extends ListChannelWithKeysResultResourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'WebChatChannel',
    ...value.toMap(),
  };
}
