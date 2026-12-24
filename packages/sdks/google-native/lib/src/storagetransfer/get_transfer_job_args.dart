// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storagetransfer_v1_get_transfer_job_args_doc}
/// Arguments for getTransferJob.
/// {@endtemplate}
/// {@macro pulumi_storagetransfer_v1_get_transfer_job_args_doc}
class const GetTransferJobArgs({
  required final pulumi.Input<String> projectId,
  required final pulumi.Input<String> transferJobId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'projectId': projectId,
      'transferJobId': transferJobId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      projectId: pulumi.decodeInput(map['projectId'], pulumi.decodeString),
      transferJobId: pulumi.decodeInput(
        map['transferJobId'],
        pulumi.decodeString,
      ),
    );
  }
}
