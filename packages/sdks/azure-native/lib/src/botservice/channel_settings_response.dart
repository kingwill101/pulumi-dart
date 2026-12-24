// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'site_response.dart';

/// Channel settings definition
class ChannelSettingsResponse {
  /// The bot icon url
  final pulumi.Input<String?>? botIconUrl;

  /// The bot id
  final pulumi.Input<String?>? botId;

  /// The channel display name
  final pulumi.Input<String?>? channelDisplayName;

  /// The channel id
  final pulumi.Input<String?>? channelId;

  /// Opt-out of local authentication and ensure only MSI and AAD can be used exclusively for authentication.
  final pulumi.Input<bool?>? disableLocalAuth;

  /// The extensionKey1
  final pulumi.Input<String?>? extensionKey1;

  /// The extensionKey2
  final pulumi.Input<String?>? extensionKey2;

  /// Whether this channel is enabled for the bot
  final pulumi.Input<bool?>? isEnabled;

  /// Whether customer needs to agree to new terms.
  final pulumi.Input<bool?>? requireTermsAgreement;

  /// The list of sites
  final pulumi.Input<List<SiteResponse>?>? sites;

  /// Creates a new [ChannelSettingsResponse].
  /// [botIconUrl] The bot icon url
  /// [botId] The bot id
  /// [channelDisplayName] The channel display name
  /// [channelId] The channel id
  /// [disableLocalAuth] Opt-out of local authentication and ensure only MSI and AAD can be used exclusively for authentication.
  /// [extensionKey1] The extensionKey1
  /// [extensionKey2] The extensionKey2
  /// [isEnabled] Whether this channel is enabled for the bot
  /// [requireTermsAgreement] Whether customer needs to agree to new terms.
  /// [sites] The list of sites
  new({
    this.botIconUrl,
    this.botId,
    this.channelDisplayName,
    this.channelId,
    this.disableLocalAuth,
    pulumi.Input<String?>? extensionKey1,
    pulumi.Input<String?>? extensionKey2,
    this.isEnabled,
    this.requireTermsAgreement,
    this.sites,
  }) : extensionKey1 = extensionKey1 ?? pulumi.Input.fromValue(''),
       extensionKey2 = extensionKey2 ?? pulumi.Input.fromValue('');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'botIconUrl': ?botIconUrl,
      'botId': ?botId,
      'channelDisplayName': ?channelDisplayName,
      'channelId': ?channelId,
      'disableLocalAuth': ?disableLocalAuth,
      'extensionKey1': ?extensionKey1,
      'extensionKey2': ?extensionKey2,
      'isEnabled': ?isEnabled,
      'requireTermsAgreement': ?requireTermsAgreement,
      'sites':
          ?pulumi.Input.mapOptionalInputValue<
            List<SiteResponse>,
            List<Map<String, dynamic>>
          >(
            sites,
            (value) =>
                pulumi.Input.encodeList<SiteResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      botIconUrl: pulumi.decodeOptionalInput(
        map['botIconUrl'],
        pulumi.decodeString,
      ),
      botId: pulumi.decodeOptionalInput(map['botId'], pulumi.decodeString),
      channelDisplayName: pulumi.decodeOptionalInput(
        map['channelDisplayName'],
        pulumi.decodeString,
      ),
      channelId: pulumi.decodeOptionalInput(
        map['channelId'],
        pulumi.decodeString,
      ),
      disableLocalAuth: pulumi.decodeOptionalInput(
        map['disableLocalAuth'],
        pulumi.decodeBool,
      ),
      extensionKey1: pulumi.decodeOptionalInput(
        map['extensionKey1'],
        pulumi.decodeString,
      ),
      extensionKey2: pulumi.decodeOptionalInput(
        map['extensionKey2'],
        pulumi.decodeString,
      ),
      isEnabled: pulumi.decodeOptionalInput(
        map['isEnabled'],
        pulumi.decodeBool,
      ),
      requireTermsAgreement: pulumi.decodeOptionalInput(
        map['requireTermsAgreement'],
        pulumi.decodeBool,
      ),
      sites: pulumi.decodeOptionalInput(
        map['sites'],
        (value) => pulumi.decodeObjectList(value, SiteResponse.fromMap),
      ),
    );
  }
}
