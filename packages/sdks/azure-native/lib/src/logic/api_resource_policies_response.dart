// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The API resource policies.
class const ApiResourcePoliciesResponse({
  /// The API level only policies XML as embedded content.
  final pulumi.Input<String?>? content,

  /// The content link to the policies.
  final pulumi.Input<String?>? contentLink,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'content': ?content, 'contentLink': ?contentLink};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeOptionalInput(map['content'], pulumi.decodeString),
      contentLink: pulumi.decodeOptionalInput(
        map['contentLink'],
        pulumi.decodeString,
      ),
    );
  }
}
