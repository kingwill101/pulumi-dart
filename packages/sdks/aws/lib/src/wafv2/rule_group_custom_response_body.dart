// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RuleGroupCustomResponseBody({
  /// Payload of the custom response.
  required final pulumi.Input<String> content,

  /// Type of content in the payload that you are defining in the `content` argument. Valid values are `TEXT_PLAIN`, `TEXT_HTML`, or `APPLICATION_JSON`.
  required final pulumi.Input<String> contentType,

  /// Unique key identifying the custom response body. This is referenced by the `customResponseBodyKey` argument in the Custom Response block.
  required final pulumi.Input<String> key,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'content': content,
      'contentType': contentType,
      'key': key,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeInput(map['content'], pulumi.decodeString),
      contentType: pulumi.decodeInput(map['contentType'], pulumi.decodeString),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
    );
  }
}
