// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cloudforce_one_request_filter.dart';

/// Result data returned by getCloudforceOneRequest.
class const GetCloudforceOneRequestResult({
  /// Identifier.
  final String? accountId,
  final String? completed,

  /// Request content.
  final String? content,
  final String? created,
  final GetCloudforceOneRequestFilter? filter,

  /// UUID.
  final String? id,

  /// Tokens for the request messages.
  final int? messageTokens,
  final String? priority,

  /// Readable Request ID.
  final String? readableId,

  /// Requested information from request.
  final String? request,

  /// UUID.
  final String? requestId,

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
      'filter': ?filter?.toMap(),
      'id': ?id,
      'messageTokens': ?messageTokens,
      'priority': ?priority,
      'readableId': ?readableId,
      'request': ?request,
      'requestId': ?requestId,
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
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetCloudforceOneRequestFilter.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      messageTokens: pulumi.decodeOptional(
        map['messageTokens'],
        pulumi.decodeInt,
      ),
      priority: pulumi.decodeOptional(map['priority'], pulumi.decodeString),
      readableId: pulumi.decodeOptional(map['readableId'], pulumi.decodeString),
      request: pulumi.decodeOptional(map['request'], pulumi.decodeString),
      requestId: pulumi.decodeOptional(map['requestId'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      summary: pulumi.decodeOptional(map['summary'], pulumi.decodeString),
      tlp: pulumi.decodeOptional(map['tlp'], pulumi.decodeString),
      tokens: pulumi.decodeOptional(map['tokens'], pulumi.decodeInt),
      updated: pulumi.decodeOptional(map['updated'], pulumi.decodeString),
    );
  }
}
