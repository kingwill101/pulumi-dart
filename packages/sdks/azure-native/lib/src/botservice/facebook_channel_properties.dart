// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'facebook_page.dart';

/// The parameters to provide for the Facebook channel.
class const FacebookChannelProperties({
  /// Facebook application id
  required final pulumi.Input<String> appId,

  /// Facebook application secret. Value only returned through POST to the action Channel List API, otherwise empty.
  final pulumi.Input<String?>? appSecret,

  /// Whether this channel is enabled for the bot
  required final pulumi.Input<bool> isEnabled,

  /// The list of Facebook pages
  final pulumi.Input<List<FacebookPage>?>? pages,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appId': appId,
      'appSecret': ?appSecret,
      'isEnabled': isEnabled,
      'pages':
          ?pulumi.Input.mapOptionalInputValue<
            List<FacebookPage>,
            List<Map<String, dynamic>>
          >(
            pages,
            (value) =>
                pulumi.Input.encodeList<FacebookPage, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appId: pulumi.decodeInput(map['appId'], pulumi.decodeString),
      appSecret: pulumi.decodeOptionalInput(
        map['appSecret'],
        pulumi.decodeString,
      ),
      isEnabled: pulumi.decodeInput(map['isEnabled'], pulumi.decodeBool),
      pages: pulumi.decodeOptionalInput(
        map['pages'],
        (value) => pulumi.decodeObjectList(value, FacebookPage.fromMap),
      ),
    );
  }
}
