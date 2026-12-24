// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The event response message received from the service URI.
class const EventResponseMessageResponse({
  /// The content of the event response message.
  final pulumi.Input<String?>? content,

  /// The headers of the event response message.
  final pulumi.Input<Map<String, String>?>? headers,

  /// The reason phrase of the event response message.
  final pulumi.Input<String?>? reasonPhrase,

  /// The status code of the event response message.
  final pulumi.Input<String?>? statusCode,

  /// The HTTP message version.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'content': ?content,
      'headers': ?headers,
      'reasonPhrase': ?reasonPhrase,
      'statusCode': ?statusCode,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeOptionalInput(map['content'], pulumi.decodeString),
      headers: pulumi.decodeOptionalInput(
        map['headers'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      reasonPhrase: pulumi.decodeOptionalInput(
        map['reasonPhrase'],
        pulumi.decodeString,
      ),
      statusCode: pulumi.decodeOptionalInput(
        map['statusCode'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
