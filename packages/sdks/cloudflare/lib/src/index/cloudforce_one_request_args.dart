// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_cloudforce_one_request_cloudforce_one_request_args_doc}
/// The set of arguments for CloudforceOneRequest.
/// {@endtemplate}
/// {@macro pulumi_index_cloudforce_one_request_cloudforce_one_request_args_doc}
class const CloudforceOneRequestArgs({
  /// Identifier.
  required final pulumi.Input<String> accountId,

  /// Request content.
  final pulumi.Input<String?>? content,

  /// Priority for analyzing the request.
  final pulumi.Input<String?>? priority,

  /// Requested information from request.
  final pulumi.Input<String?>? requestType,

  /// Brief description of the request.
  final pulumi.Input<String?>? summary,

  /// The CISA defined Traffic Light Protocol (TLP).
  /// Available values: "clear", "amber", "amber-strict", "green", "red".
  final pulumi.Input<String?>? tlp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'content': ?content,
      'priority': ?priority,
      'requestType': ?requestType,
      'summary': ?summary,
      'tlp': ?tlp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      content: pulumi.decodeOptionalInput(map['content'], pulumi.decodeString),
      priority: pulumi.decodeOptionalInput(
        map['priority'],
        pulumi.decodeString,
      ),
      requestType: pulumi.decodeOptionalInput(
        map['requestType'],
        pulumi.decodeString,
      ),
      summary: pulumi.decodeOptionalInput(map['summary'], pulumi.decodeString),
      tlp: pulumi.decodeOptionalInput(map['tlp'], pulumi.decodeString),
    );
  }
}
