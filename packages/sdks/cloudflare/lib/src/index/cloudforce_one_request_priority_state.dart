// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering CloudforceOneRequestPriority resources.
class const CloudforceOneRequestPriorityState({
  /// Identifier.
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<String?>? completed,

  /// Request content.
  final pulumi.Input<String?>? content,
  final pulumi.Input<String?>? created,

  /// List of labels.
  final pulumi.Input<List<String>?>? labels,

  /// Tokens for the request messages.
  final pulumi.Input<int?>? messageTokens,

  /// Priority.
  final pulumi.Input<int?>? priority,

  /// Readable Request ID.
  final pulumi.Input<String?>? readableId,

  /// Requested information from request.
  final pulumi.Input<String?>? request,

  /// Requirement.
  final pulumi.Input<String?>? requirement,

  /// Request Status.
  /// Available values: "open", "accepted", "reported", "approved", "completed", "declined".
  final pulumi.Input<String?>? status,

  /// Brief description of the request.
  final pulumi.Input<String?>? summary,

  /// The CISA defined Traffic Light Protocol (TLP).
  /// Available values: "clear", "amber", "amber-strict", "green", "red".
  final pulumi.Input<String?>? tlp,

  /// Tokens for the request.
  final pulumi.Input<int?>? tokens,
  final pulumi.Input<String?>? updated,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'completed': ?completed,
      'content': ?content,
      'created': ?created,
      'labels': ?labels,
      'messageTokens': ?messageTokens,
      'priority': ?priority,
      'readableId': ?readableId,
      'request': ?request,
      'requirement': ?requirement,
      'status': ?status,
      'summary': ?summary,
      'tlp': ?tlp,
      'tokens': ?tokens,
      'updated': ?updated,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      completed: pulumi.decodeOptionalInput(
        map['completed'],
        pulumi.decodeString,
      ),
      content: pulumi.decodeOptionalInput(map['content'], pulumi.decodeString),
      created: pulumi.decodeOptionalInput(map['created'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      messageTokens: pulumi.decodeOptionalInput(
        map['messageTokens'],
        pulumi.decodeInt,
      ),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      readableId: pulumi.decodeOptionalInput(
        map['readableId'],
        pulumi.decodeString,
      ),
      request: pulumi.decodeOptionalInput(map['request'], pulumi.decodeString),
      requirement: pulumi.decodeOptionalInput(
        map['requirement'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      summary: pulumi.decodeOptionalInput(map['summary'], pulumi.decodeString),
      tlp: pulumi.decodeOptionalInput(map['tlp'], pulumi.decodeString),
      tokens: pulumi.decodeOptionalInput(map['tokens'], pulumi.decodeInt),
      updated: pulumi.decodeOptionalInput(map['updated'], pulumi.decodeString),
    );
  }
}
