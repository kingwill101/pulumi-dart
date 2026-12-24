// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DatabaseUserSettingAcl({
  /// An identifier for the ACL, this will be automatically assigned when you create an ACL entry
  final pulumi.Input<String?>? id,

  /// The permission level applied to the ACL. This includes "admin", "consume", "produce", and "produceconsume". "admin" allows for producing and consuming as well as add/delete/update permission for topics. "consume" allows only for reading topic messages. "produce" allows only for writing topic messages. "produceconsume" allows for both reading and writing topic messages.
  required final pulumi.Input<String> permission,

  /// A regex for matching the topic(s) that this ACL should apply to. The regex can assume one of 3 patterns: "*", "&lt;prefix&gt;*", or "&lt;literal&gt;". "*" is a special value indicating a wildcard that matches on all topics. "&lt;prefix&gt;*" defines a regex that matches all topics with the prefix. "&lt;literal&gt;" performs an exact match on a topic name and only applies to that topic.
  required final pulumi.Input<String> topic,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'permission': permission,
      'topic': topic,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      permission: pulumi.decodeInput(map['permission'], pulumi.decodeString),
      topic: pulumi.decodeInput(map['topic'], pulumi.decodeString),
    );
  }
}
