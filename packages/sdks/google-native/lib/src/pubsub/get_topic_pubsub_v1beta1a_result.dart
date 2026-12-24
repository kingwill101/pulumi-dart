// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getTopic.
class const GetTopicPubsubV1beta1aResult({
  /// Name of the topic.
  final String? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(name: pulumi.decodeOptional(map['name'], pulumi.decodeString));
  }
}
