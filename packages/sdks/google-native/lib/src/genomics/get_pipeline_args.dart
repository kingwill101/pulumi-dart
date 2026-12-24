// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_genomics_v1alpha2_get_pipeline_args_doc}
/// Arguments for getPipeline.
/// {@endtemplate}
/// {@macro pulumi_genomics_v1alpha2_get_pipeline_args_doc}
class const GetPipelineArgs({required final pulumi.Input<String> pipelineId}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'pipelineId': pipelineId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pipelineId: pulumi.decodeInput(map['pipelineId'], pulumi.decodeString),
    );
  }
}
