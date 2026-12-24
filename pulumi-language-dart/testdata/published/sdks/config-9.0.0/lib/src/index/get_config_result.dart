// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getConfig.
class const GetConfigResult({
  final String? text,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'text': ?text,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      text: pulumi.decodeOptional(map['text'], pulumi.decodeString),
    );
  }
}
