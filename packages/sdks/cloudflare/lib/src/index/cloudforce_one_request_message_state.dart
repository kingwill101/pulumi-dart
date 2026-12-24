// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering CloudforceOneRequestMessage resources.
class const CloudforceOneRequestMessageState({
  /// Identifier.
  final pulumi.Input<String?>? accountId,

  /// Author of message.
  final pulumi.Input<String?>? author,

  /// Content of message.
  final pulumi.Input<String?>? content,

  /// Defines the message creation time.
  final pulumi.Input<String?>? created,

  /// Whether the message is a follow-on request.
  final pulumi.Input<bool?>? isFollowOnRequest,

  /// UUID.
  final pulumi.Input<String?>? requestId,

  /// Defines the message last updated time.
  final pulumi.Input<String?>? updated,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'author': ?author,
      'content': ?content,
      'created': ?created,
      'isFollowOnRequest': ?isFollowOnRequest,
      'requestId': ?requestId,
      'updated': ?updated,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      author: pulumi.decodeOptionalInput(map['author'], pulumi.decodeString),
      content: pulumi.decodeOptionalInput(map['content'], pulumi.decodeString),
      created: pulumi.decodeOptionalInput(map['created'], pulumi.decodeString),
      isFollowOnRequest: pulumi.decodeOptionalInput(
        map['isFollowOnRequest'],
        pulumi.decodeBool,
      ),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
      updated: pulumi.decodeOptionalInput(map['updated'], pulumi.decodeString),
    );
  }
}
