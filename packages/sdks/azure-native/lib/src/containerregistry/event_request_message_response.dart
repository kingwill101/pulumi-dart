// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'event_content_response.dart';

/// The event request message sent to the service URI.
class const EventRequestMessageResponse({
  /// The content of the event request message.
  final pulumi.Input<EventContentResponse?>? content,

  /// The headers of the event request message.
  final pulumi.Input<Map<String, String>?>? headers,

  /// The HTTP method used to send the event request message.
  final pulumi.Input<String?>? method,

  /// The URI used to send the event request message.
  final pulumi.Input<String?>? requestUri,

  /// The HTTP message version.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'content':
          ?pulumi.Input.mapOptionalInputValue<
            EventContentResponse,
            Map<String, dynamic>
          >(content, (value) => value.toMap()),
      'headers': ?headers,
      'method': ?method,
      'requestUri': ?requestUri,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeOptionalObjectInput(
        map['content'],
        EventContentResponse.fromMap,
      ),
      headers: pulumi.decodeOptionalInput(
        map['headers'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      method: pulumi.decodeOptionalInput(map['method'], pulumi.decodeString),
      requestUri: pulumi.decodeOptionalInput(
        map['requestUri'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
