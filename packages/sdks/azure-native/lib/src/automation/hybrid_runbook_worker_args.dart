// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_automation_hybrid_runbook_worker_args_doc}
/// The set of arguments for HybridRunbookWorker.
/// {@endtemplate}
/// {@macro pulumi_automation_hybrid_runbook_worker_args_doc}
class const HybridRunbookWorkerArgs({
  /// The name of the automation account.
  required final pulumi.Input<String> automationAccountName,

  /// The hybrid runbook worker group name
  required final pulumi.Input<String> hybridRunbookWorkerGroupName,

  /// The hybrid runbook worker id
  final pulumi.Input<String?>? hybridRunbookWorkerId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Azure Resource Manager Id for a virtual machine.
  final pulumi.Input<String?>? vmResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automationAccountName': automationAccountName,
      'hybridRunbookWorkerGroupName': hybridRunbookWorkerGroupName,
      'hybridRunbookWorkerId': ?hybridRunbookWorkerId,
      'resourceGroupName': resourceGroupName,
      'vmResourceId': ?vmResourceId,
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
      hybridRunbookWorkerId: pulumi.decodeOptionalInput(
        map['hybridRunbookWorkerId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      vmResourceId: pulumi.decodeOptionalInput(
        map['vmResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
