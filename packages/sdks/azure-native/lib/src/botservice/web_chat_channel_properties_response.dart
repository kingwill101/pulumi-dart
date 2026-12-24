// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_chat_site_response.dart';

/// The parameters to provide for the Web Chat channel.
class const WebChatChannelPropertiesResponse({
  /// The list of Web Chat sites
  final pulumi.Input<List<WebChatSiteResponse>?>? sites,

  /// Web chat control embed code
  required final pulumi.Input<String> webChatEmbedCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sites':
          ?pulumi.Input.mapOptionalInputValue<
            List<WebChatSiteResponse>,
            List<Map<String, dynamic>>
          >(
            sites,
            (value) =>
                pulumi.Input.encodeList<
                  WebChatSiteResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'webChatEmbedCode': webChatEmbedCode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sites: pulumi.decodeOptionalInput(
        map['sites'],
        (value) => pulumi.decodeObjectList(value, WebChatSiteResponse.fromMap),
      ),
      webChatEmbedCode: pulumi.decodeInput(
        map['webChatEmbedCode'],
        pulumi.decodeString,
      ),
    );
  }
}
