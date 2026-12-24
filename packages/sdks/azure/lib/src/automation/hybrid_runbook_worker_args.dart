// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_automation_hybrid_runbook_worker_hybrid_runbook_worker_args_doc}
/// The set of arguments for HybridRunbookWorker.
/// {@endtemplate}
/// {@macro pulumi_automation_hybrid_runbook_worker_hybrid_runbook_worker_args_doc}
class const HybridRunbookWorkerArgs({
  /// The name of the automation account in which the Hybrid Worker is created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> automationAccountName,

  /// The name of the Resource Group where the Automation should exist. Changing this forces a new Automation to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The ID of the virtual machine used for this HybridWorker. Changing this forces a new Automation to be created.
  required final pulumi.Input<String> vmResourceId,

  /// The name of the HybridWorker Group. Changing this forces a new Automation to be created.
  required final pulumi.Input<String> workerGroupName,

  /// Specify the ID of this HybridWorker in UUID notation. Changing this forces a new Automation to be created.
  required final pulumi.Input<String> workerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automationAccountName': automationAccountName,
      'resourceGroupName': resourceGroupName,
      'vmResourceId': vmResourceId,
      'workerGroupName': workerGroupName,
      'workerId': workerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automationAccountName: pulumi.decodeInput(
        map['automationAccountName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      vmResourceId: pulumi.decodeInput(
        map['vmResourceId'],
        pulumi.decodeString,
      ),
      workerGroupName: pulumi.decodeInput(
        map['workerGroupName'],
        pulumi.decodeString,
      ),
      workerId: pulumi.decodeInput(map['workerId'], pulumi.decodeString),
    );
  }
}
