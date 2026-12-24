// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getCloudforceOneRequestPriority.
class const GetCloudforceOneRequestPriorityResult({
  /// Identifier.
  final String? accountId,
  final String? completed,

  /// Request content.
  final String? content,
  final String? created,

  /// UUID.
  final String? id,

  /// Tokens for the request messages.
  final int? messageTokens,
  final String? priority,

  /// UUID.
  final String? priorityId,

  /// Readable Request ID.
  final String? readableId,

  /// Requested information from request.
  final String? request,

  /// Request Status.
  /// Available values: "open", "accepted", "reported", "approved", "completed", "declined".
  final String? status,

  /// Brief description of the request.
  final String? summary,

  /// The CISA defined Traffic Light Protocol (TLP).
  /// Available values: "clear", "amber", "amber-strict", "green", "red".
  final String? tlp,

  /// Tokens for the request.
  final int? tokens,
  final String? updated,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'completed': ?completed,
      'content': ?content,
      'created': ?created,
      'id': ?id,
      'messageTokens': ?messageTokens,
      'priority': ?priority,
      'priorityId': ?priorityId,
      'readableId': ?readableId,
      'request': ?request,
      'status': ?status,
      'summary': ?summary,
      'tlp': ?tlp,
      'tokens': ?tokens,
      'updated': ?updated,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      completed: pulumi.decodeOptional(map['completed'], pulumi.decodeString),
      content: pulumi.decodeOptional(map['content'], pulumi.decodeString),
      created: pulumi.decodeOptional(map['created'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      messageTokens: pulumi.decodeOptional(
        map['messageTokens'],
        pulumi.decodeInt,
      ),
      priority: pulumi.decodeOptional(map['priority'], pulumi.decodeString),
      priorityId: pulumi.decodeOptional(map['priorityId'], pulumi.decodeString),
      readableId: pulumi.decodeOptional(map['readableId'], pulumi.decodeString),
      request: pulumi.decodeOptional(map['request'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      summary: pulumi.decodeOptional(map['summary'], pulumi.decodeString),
      tlp: pulumi.decodeOptional(map['tlp'], pulumi.decodeString),
      tokens: pulumi.decodeOptional(map['tokens'], pulumi.decodeInt),
      updated: pulumi.decodeOptional(map['updated'], pulumi.decodeString),
    );
  }
}
