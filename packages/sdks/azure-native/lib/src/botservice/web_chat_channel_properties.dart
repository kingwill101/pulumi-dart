// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_chat_site.dart';

/// The parameters to provide for the Web Chat channel.
class const WebChatChannelProperties({
  /// The list of Web Chat sites
  final pulumi.Input<List<WebChatSite>?>? sites,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sites':
          ?pulumi.Input.mapOptionalInputValue<
            List<WebChatSite>,
            List<Map<String, dynamic>>
          >(
            sites,
            (value) =>
                pulumi.Input.encodeList<WebChatSite, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sites: pulumi.decodeOptionalInput(
        map['sites'],
        (value) => pulumi.decodeObjectList(value, WebChatSite.fromMap),
      ),
    );
  }
}
