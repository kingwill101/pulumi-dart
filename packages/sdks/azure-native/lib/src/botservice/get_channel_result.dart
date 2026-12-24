import 'package:pulumi/pulumi.dart' as pulumi;

import 'acs_chat_channel_response.dart';
import 'alexa_channel_response.dart';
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

/// Result data returned by getChannel.
class const GetChannelResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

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
  GetChannelResultPropertiesUnion? get propertiesValue => pulumi.decodeOptional(
    properties,
    GetChannelResultPropertiesUnion.fromValue,
  );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'etag': ?etag,
      'id': ?id,
      'kind': ?kind,
      'location': ?location,
      'name': ?name,
      'properties': ?properties,
      'sku': ?sku?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptional(map['properties'], (value) => value),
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
sealed class GetChannelResultPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetChannelResultPropertiesUnion item => item,
    AcsChatChannelResponse item =>
      GetChannelResultPropertiesUnionAsAcsChatChannelResponse(item),
    AlexaChannelResponse item =>
      GetChannelResultPropertiesUnionAsAlexaChannelResponse(item),
    DirectLineChannelResponse item =>
      GetChannelResultPropertiesUnionAsDirectLineChannelResponse(item),
    DirectLineSpeechChannelResponse item =>
      GetChannelResultPropertiesUnionAsDirectLineSpeechChannelResponse(item),
    EmailChannelResponse item =>
      GetChannelResultPropertiesUnionAsEmailChannelResponse(item),
    FacebookChannelResponse item =>
      GetChannelResultPropertiesUnionAsFacebookChannelResponse(item),
    KikChannelResponse item =>
      GetChannelResultPropertiesUnionAsKikChannelResponse(item),
    LineChannelResponse item =>
      GetChannelResultPropertiesUnionAsLineChannelResponse(item),
    M365ExtensionsResponse item =>
      GetChannelResultPropertiesUnionAsM365ExtensionsResponse(item),
    MsTeamsChannelResponse item =>
      GetChannelResultPropertiesUnionAsMsTeamsChannelResponse(item),
    OmnichannelResponse item =>
      GetChannelResultPropertiesUnionAsOmnichannelResponse(item),
    OutlookChannelResponse item =>
      GetChannelResultPropertiesUnionAsOutlookChannelResponse(item),
    SearchAssistantResponse item =>
      GetChannelResultPropertiesUnionAsSearchAssistantResponse(item),
    SkypeChannelResponse item =>
      GetChannelResultPropertiesUnionAsSkypeChannelResponse(item),
    SlackChannelResponse item =>
      GetChannelResultPropertiesUnionAsSlackChannelResponse(item),
    SmsChannelResponse item =>
      GetChannelResultPropertiesUnionAsSmsChannelResponse(item),
    TelegramChannelResponse item =>
      GetChannelResultPropertiesUnionAsTelegramChannelResponse(item),
    TelephonyChannelResponse item =>
      GetChannelResultPropertiesUnionAsTelephonyChannelResponse(item),
    WebChatChannelResponse item =>
      GetChannelResultPropertiesUnionAsWebChatChannelResponse(item),
    Map map => pulumi.decodeObject(
      map,
      GetChannelResultPropertiesUnion.fromMap,
    ),
    _ => throw FormatException('Invalid GetChannelResultPropertiesUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['channelName']) {
    'AcsChatChannel' => GetChannelResultPropertiesUnionAsAcsChatChannelResponse(
      AcsChatChannelResponse.fromMap(map),
    ),
    'AlexaChannel' => GetChannelResultPropertiesUnionAsAlexaChannelResponse(
      AlexaChannelResponse.fromMap(map),
    ),
    'DirectLineChannel' =>
      GetChannelResultPropertiesUnionAsDirectLineChannelResponse(
        DirectLineChannelResponse.fromMap(map),
      ),
    'DirectLineSpeechChannel' =>
      GetChannelResultPropertiesUnionAsDirectLineSpeechChannelResponse(
        DirectLineSpeechChannelResponse.fromMap(map),
      ),
    'EmailChannel' => GetChannelResultPropertiesUnionAsEmailChannelResponse(
      EmailChannelResponse.fromMap(map),
    ),
    'FacebookChannel' =>
      GetChannelResultPropertiesUnionAsFacebookChannelResponse(
        FacebookChannelResponse.fromMap(map),
      ),
    'KikChannel' => GetChannelResultPropertiesUnionAsKikChannelResponse(
      KikChannelResponse.fromMap(map),
    ),
    'LineChannel' => GetChannelResultPropertiesUnionAsLineChannelResponse(
      LineChannelResponse.fromMap(map),
    ),
    'M365Extensions' => GetChannelResultPropertiesUnionAsM365ExtensionsResponse(
      M365ExtensionsResponse.fromMap(map),
    ),
    'MsTeamsChannel' => GetChannelResultPropertiesUnionAsMsTeamsChannelResponse(
      MsTeamsChannelResponse.fromMap(map),
    ),
    'Omnichannel' => GetChannelResultPropertiesUnionAsOmnichannelResponse(
      OmnichannelResponse.fromMap(map),
    ),
    'OutlookChannel' => GetChannelResultPropertiesUnionAsOutlookChannelResponse(
      OutlookChannelResponse.fromMap(map),
    ),
    'SearchAssistant' =>
      GetChannelResultPropertiesUnionAsSearchAssistantResponse(
        SearchAssistantResponse.fromMap(map),
      ),
    'SkypeChannel' => GetChannelResultPropertiesUnionAsSkypeChannelResponse(
      SkypeChannelResponse.fromMap(map),
    ),
    'SlackChannel' => GetChannelResultPropertiesUnionAsSlackChannelResponse(
      SlackChannelResponse.fromMap(map),
    ),
    'SmsChannel' => GetChannelResultPropertiesUnionAsSmsChannelResponse(
      SmsChannelResponse.fromMap(map),
    ),
    'TelegramChannel' =>
      GetChannelResultPropertiesUnionAsTelegramChannelResponse(
        TelegramChannelResponse.fromMap(map),
      ),
    'TelephonyChannel' =>
      GetChannelResultPropertiesUnionAsTelephonyChannelResponse(
        TelephonyChannelResponse.fromMap(map),
      ),
    'WebChatChannel' => GetChannelResultPropertiesUnionAsWebChatChannelResponse(
      WebChatChannelResponse.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown GetChannelResultPropertiesUnion discriminator',
    ),
  };
}

final class const GetChannelResultPropertiesUnionAsAcsChatChannelResponse(
  final AcsChatChannelResponse value,
) extends GetChannelResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'AcsChatChannel',
    ...value.toMap(),
  };
}

final class const GetChannelResultPropertiesUnionAsAlexaChannelResponse(
  final AlexaChannelResponse value,
) extends GetChannelResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'AlexaChannel',
    ...value.toMap(),
  };
}

final class const GetChannelResultPropertiesUnionAsDirectLineChannelResponse(
  final DirectLineChannelResponse value,
) extends GetChannelResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'DirectLineChannel',
    ...value.toMap(),
  };
}

final class const GetChannelResultPropertiesUnionAsDirectLineSpeechChannelResponse(
  final DirectLineSpeechChannelResponse value,
) extends GetChannelResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'DirectLineSpeechChannel',
    ...value.toMap(),
  };
}

final class const GetChannelResultPropertiesUnionAsEmailChannelResponse(
  final EmailChannelResponse value,
) extends GetChannelResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'EmailChannel',
    ...value.toMap(),
  };
}

final class const GetChannelResultPropertiesUnionAsFacebookChannelResponse(
  final FacebookChannelResponse value,
) extends GetChannelResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'FacebookChannel',
    ...value.toMap(),
  };
}

final class const GetChannelResultPropertiesUnionAsKikChannelResponse(
  final KikChannelResponse value,
) extends GetChannelResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'KikChannel',
    ...value.toMap(),
  };
}

final class const GetChannelResultPropertiesUnionAsLineChannelResponse(
  final LineChannelResponse value,
) extends GetChannelResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'LineChannel',
    ...value.toMap(),
  };
}

final class const GetChannelResultPropertiesUnionAsM365ExtensionsResponse(
  final M365ExtensionsResponse value,
) extends GetChannelResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'M365Extensions',
    ...value.toMap(),
  };
}

final class const GetChannelResultPropertiesUnionAsMsTeamsChannelResponse(
  final MsTeamsChannelResponse value,
) extends GetChannelResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'MsTeamsChannel',
    ...value.toMap(),
  };
}

final class const GetChannelResultPropertiesUnionAsOmnichannelResponse(
  final OmnichannelResponse value,
) extends GetChannelResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'Omnichannel',
    ...value.toMap(),
  };
}

final class const GetChannelResultPropertiesUnionAsOutlookChannelResponse(
  final OutlookChannelResponse value,
) extends GetChannelResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'OutlookChannel',
    ...value.toMap(),
  };
}

final class const GetChannelResultPropertiesUnionAsSearchAssistantResponse(
  final SearchAssistantResponse value,
) extends GetChannelResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'SearchAssistant',
    ...value.toMap(),
  };
}

final class const GetChannelResultPropertiesUnionAsSkypeChannelResponse(
  final SkypeChannelResponse value,
) extends GetChannelResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'SkypeChannel',
    ...value.toMap(),
  };
}

final class const GetChannelResultPropertiesUnionAsSlackChannelResponse(
  final SlackChannelResponse value,
) extends GetChannelResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'SlackChannel',
    ...value.toMap(),
  };
}

final class const GetChannelResultPropertiesUnionAsSmsChannelResponse(
  final SmsChannelResponse value,
) extends GetChannelResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'SmsChannel',
    ...value.toMap(),
  };
}

final class const GetChannelResultPropertiesUnionAsTelegramChannelResponse(
  final TelegramChannelResponse value,
) extends GetChannelResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'TelegramChannel',
    ...value.toMap(),
  };
}

final class const GetChannelResultPropertiesUnionAsTelephonyChannelResponse(
  final TelephonyChannelResponse value,
) extends GetChannelResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'TelephonyChannel',
    ...value.toMap(),
  };
}

final class const GetChannelResultPropertiesUnionAsWebChatChannelResponse(
  final WebChatChannelResponse value,
) extends GetChannelResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'channelName': 'WebChatChannel',
    ...value.toMap(),
  };
}
