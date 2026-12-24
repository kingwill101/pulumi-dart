// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_gradientai_indexing_job_cancel_gradientai_indexing_job_cancel_args_doc}
/// The set of arguments for GradientaiIndexingJobCancel.
/// {@endtemplate}
/// {@macro pulumi_index_gradientai_indexing_job_cancel_gradientai_indexing_job_cancel_args_doc}
class const GradientaiIndexingJobCancelArgs({
  /// The UUID of the indexing job to cancel.
  required final pulumi.Input<String> uuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'uuid': uuid};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(uuid: pulumi.decodeInput(map['uuid'], pulumi.decodeString));
  }
}
