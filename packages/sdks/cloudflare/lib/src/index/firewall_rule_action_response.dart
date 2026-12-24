// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FirewallRuleActionResponse({
  /// The response body to return. The value must conform to the configured content type.
  final pulumi.Input<String?>? body,

  /// The content type of the body. Must be one of the following: `text/plain`, `text/xml`, or `application/json`.
  final pulumi.Input<String?>? contentType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'body': ?body, 'contentType': ?contentType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      body: pulumi.decodeOptionalInput(map['body'], pulumi.decodeString),
      contentType: pulumi.decodeOptionalInput(
        map['contentType'],
        pulumi.decodeString,
      ),
    );
  }
}
