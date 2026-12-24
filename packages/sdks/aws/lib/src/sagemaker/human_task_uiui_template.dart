// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const HumanTaskUIUiTemplate({
  /// The content of the Liquid template for the worker user interface.
  final pulumi.Input<String?>? content,

  /// The SHA-256 digest of the contents of the template.
  final pulumi.Input<String?>? contentSha256,

  /// The URL for the user interface template.
  final pulumi.Input<String?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'content': ?content,
      'contentSha256': ?contentSha256,
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeOptionalInput(map['content'], pulumi.decodeString),
      contentSha256: pulumi.decodeOptionalInput(
        map['contentSha256'],
        pulumi.decodeString,
      ),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}
