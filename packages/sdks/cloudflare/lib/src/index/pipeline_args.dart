// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_pipeline_pipeline_args_doc}
/// The set of arguments for Pipeline.
/// {@endtemplate}
/// {@macro pulumi_index_pipeline_pipeline_args_doc}
class const PipelineArgs({
  /// Specifies the public ID of the account.
  required final pulumi.Input<String> accountId,

  /// Specifies the name of the Pipeline.
  required final pulumi.Input<String> name,

  /// Specifies SQL for the Pipeline processing flow.
  required final pulumi.Input<String> sql,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountId': accountId, 'name': name, 'sql': sql};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      sql: pulumi.decodeInput(map['sql'], pulumi.decodeString),
    );
  }
}
