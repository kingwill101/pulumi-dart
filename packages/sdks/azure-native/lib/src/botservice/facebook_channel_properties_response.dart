// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'facebook_page_response.dart';

/// The parameters to provide for the Facebook channel.
class const FacebookChannelPropertiesResponse({
  /// Facebook application id
  required final pulumi.Input<String> appId,

  /// Facebook application secret. Value only returned through POST to the action Channel List API, otherwise empty.
  final pulumi.Input<String?>? appSecret,

  /// Callback Url
  required final pulumi.Input<String> callbackUrl,

  /// Whether this channel is enabled for the bot
  required final pulumi.Input<bool> isEnabled,

  /// The list of Facebook pages
  final pulumi.Input<List<FacebookPageResponse>?>? pages,

  /// Verify token. Value only returned through POST to the action Channel List API, otherwise empty.
  required final pulumi.Input<String> verifyToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appId': appId,
      'appSecret': ?appSecret,
      'callbackUrl': callbackUrl,
      'isEnabled': isEnabled,
      'pages':
          ?pulumi.Input.mapOptionalInputValue<
            List<FacebookPageResponse>,
            List<Map<String, dynamic>>
          >(
            pages,
            (value) =>
                pulumi.Input.encodeList<
                  FacebookPageResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'verifyToken': verifyToken,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appId: pulumi.decodeInput(map['appId'], pulumi.decodeString),
      appSecret: pulumi.decodeOptionalInput(
        map['appSecret'],
        pulumi.decodeString,
      ),
      callbackUrl: pulumi.decodeInput(map['callbackUrl'], pulumi.decodeString),
      isEnabled: pulumi.decodeInput(map['isEnabled'], pulumi.decodeBool),
      pages: pulumi.decodeOptionalInput(
        map['pages'],
        (value) => pulumi.decodeObjectList(value, FacebookPageResponse.fromMap),
      ),
      verifyToken: pulumi.decodeInput(map['verifyToken'], pulumi.decodeString),
    );
  }
}
