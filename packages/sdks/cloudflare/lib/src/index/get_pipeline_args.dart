// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_pipeline_get_pipeline_args_doc}
/// Arguments for getPipeline.
/// {@endtemplate}
/// {@macro pulumi_index_get_pipeline_get_pipeline_args_doc}
class const GetPipelineArgs({
  /// Specifies the public ID of the account.
  final pulumi.Input<String?>? accountId,

  /// Specifies the public ID of the pipeline.
  required final pulumi.Input<String> pipelineId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountId': ?accountId, 'pipelineId': pipelineId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      pipelineId: pulumi.decodeInput(map['pipelineId'], pulumi.decodeString),
    );
  }
}
