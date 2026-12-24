// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getSession.
class const GetSessionResult({
  /// The approximate timestamp when the session is last used. It is typically earlier than the actual last use time.
  final String? approximateLastUseTime,

  /// The timestamp when the session is created.
  final String? createTime,

  /// The database role which created this session.
  final String? creatorRole,

  /// The labels for the session. * Label keys must be between 1 and 63 characters long and must conform to the following regular expression: `[a-z]([-a-z0-9]*[a-z0-9])?`. * Label values must be between 0 and 63 characters long and must conform to the regular expression `([a-z]([-a-z0-9]*[a-z0-9])?)?`. * No more than 64 labels can be associated with a given session. See https://goo.gl/xmQnxf for more information on and examples of labels.
  final Map<String, String>? labels,

  /// The name of the session. This is always system-assigned.
  final String? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'approximateLastUseTime': ?approximateLastUseTime,
      'createTime': ?createTime,
      'creatorRole': ?creatorRole,
      'labels': ?labels,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      approximateLastUseTime: pulumi.decodeOptional(
        map['approximateLastUseTime'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      creatorRole: pulumi.decodeOptional(
        map['creatorRole'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
    );
  }
}
