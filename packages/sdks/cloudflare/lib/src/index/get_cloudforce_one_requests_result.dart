// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCloudforceOneRequestsResult({
  /// Request completion time.
  required final pulumi.Input<String> completed,

  /// Request creation time.
  required final pulumi.Input<String> created,

  /// UUID.
  required final pulumi.Input<String> id,

  /// Tokens for the request messages.
  required final pulumi.Input<int> messageTokens,

  /// Available values: "routine", "high", "urgent".
  required final pulumi.Input<String> priority,

  /// Readable Request ID.
  required final pulumi.Input<String> readableId,

  /// Requested information from request.
  required final pulumi.Input<String> request,

  /// Request Status.
  /// Available values: "open", "accepted", "reported", "approved", "completed", "declined".
  required final pulumi.Input<String> status,

  /// Brief description of the request.
  required final pulumi.Input<String> summary,

  /// The CISA defined Traffic Light Protocol (TLP).
  /// Available values: "clear", "amber", "amber-strict", "green", "red".
  required final pulumi.Input<String> tlp,

  /// Tokens for the request.
  required final pulumi.Input<int> tokens,

  /// Request last updated time.
  required final pulumi.Input<String> updated,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'completed': completed,
      'created': created,
      'id': id,
      'messageTokens': messageTokens,
      'priority': priority,
      'readableId': readableId,
      'request': request,
      'status': status,
      'summary': summary,
      'tlp': tlp,
      'tokens': tokens,
      'updated': updated,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      completed: pulumi.decodeInput(map['completed'], pulumi.decodeString),
      created: pulumi.decodeInput(map['created'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      messageTokens: pulumi.decodeInput(map['messageTokens'], pulumi.decodeInt),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeString),
      readableId: pulumi.decodeInput(map['readableId'], pulumi.decodeString),
      request: pulumi.decodeInput(map['request'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      summary: pulumi.decodeInput(map['summary'], pulumi.decodeString),
      tlp: pulumi.decodeInput(map['tlp'], pulumi.decodeString),
      tokens: pulumi.decodeInput(map['tokens'], pulumi.decodeInt),
      updated: pulumi.decodeInput(map['updated'], pulumi.decodeString),
    );
  }
}
