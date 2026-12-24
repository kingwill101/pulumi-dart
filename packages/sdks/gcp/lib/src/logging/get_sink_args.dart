// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_logging_get_sink_get_sink_args_doc}
/// Arguments for getSink.
/// {@endtemplate}
/// {@macro pulumi_logging_get_sink_get_sink_args_doc}
class const GetSinkArgs({
  /// The identifier for the resource.
  /// Examples:
  ///
  /// - `projects/[PROJECT_ID]/sinks/[SINK_NAME]`
  /// - `organizations/[ORGANIZATION_ID]/sinks/[SINK_NAME]`
  /// -  `billingAccounts/[BILLING_ACCOUNT_ID]/sinks/[SINK_NAME]`
  /// - `folders/[FOLDER_ID]/sinks/[SINK_NAME]`
  required final pulumi.Input<String> id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(id: pulumi.decodeInput(map['id'], pulumi.decodeString));
  }
}
