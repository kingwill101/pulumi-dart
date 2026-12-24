// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_automation_get_hybrid_runbook_worker_args_doc}
/// Arguments for getHybridRunbookWorker.
/// {@endtemplate}
/// {@macro pulumi_automation_get_hybrid_runbook_worker_args_doc}
class const GetHybridRunbookWorkerArgs({
  /// The name of the automation account.
  required final pulumi.Input<String> automationAccountName,

  /// The hybrid runbook worker group name
  required final pulumi.Input<String> hybridRunbookWorkerGroupName,

  /// The hybrid runbook worker id
  required final pulumi.Input<String> hybridRunbookWorkerId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automationAccountName': automationAccountName,
      'hybridRunbookWorkerGroupName': hybridRunbookWorkerGroupName,
      'hybridRunbookWorkerId': hybridRunbookWorkerId,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automationAccountName: pulumi.decodeInput(
        map['automationAccountName'],
        pulumi.decodeString,
      ),
      hybridRunbookWorkerGroupName: pulumi.decodeInput(
        map['hybridRunbookWorkerGroupName'],
        pulumi.decodeString,
      ),
      hybridRunbookWorkerId: pulumi.decodeInput(
        map['hybridRunbookWorkerId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
