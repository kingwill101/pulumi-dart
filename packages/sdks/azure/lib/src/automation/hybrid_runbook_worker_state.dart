// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering HybridRunbookWorker resources.
class const HybridRunbookWorkerState({
  /// The name of the automation account in which the Hybrid Worker is created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? automationAccountName,

  /// The IP address of assigned machine.
  final pulumi.Input<String?>? ip,

  /// Last Heartbeat from the Worker.
  final pulumi.Input<String?>? lastSeenDateTime,

  /// The registration time of the worker machine.
  final pulumi.Input<String?>? registrationDateTime,

  /// The name of the Resource Group where the Automation should exist. Changing this forces a new Automation to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// The ID of the virtual machine used for this HybridWorker. Changing this forces a new Automation to be created.
  final pulumi.Input<String?>? vmResourceId,

  /// The name of the HybridWorker Group. Changing this forces a new Automation to be created.
  final pulumi.Input<String?>? workerGroupName,

  /// Specify the ID of this HybridWorker in UUID notation. Changing this forces a new Automation to be created.
  final pulumi.Input<String?>? workerId,

  /// The name of HybridWorker.
  final pulumi.Input<String?>? workerName,

  /// The type of the HybridWorker, the possible values are `HybridV1` and `HybridV2`.
  final pulumi.Input<String?>? workerType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automationAccountName': ?automationAccountName,
      'ip': ?ip,
      'lastSeenDateTime': ?lastSeenDateTime,
      'registrationDateTime': ?registrationDateTime,
      'resourceGroupName': ?resourceGroupName,
      'vmResourceId': ?vmResourceId,
      'workerGroupName': ?workerGroupName,
      'workerId': ?workerId,
      'workerName': ?workerName,
      'workerType': ?workerType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automationAccountName: pulumi.decodeOptionalInput(
        map['automationAccountName'],
        pulumi.decodeString,
      ),
      ip: pulumi.decodeOptionalInput(map['ip'], pulumi.decodeString),
      lastSeenDateTime: pulumi.decodeOptionalInput(
        map['lastSeenDateTime'],
        pulumi.decodeString,
      ),
      registrationDateTime: pulumi.decodeOptionalInput(
        map['registrationDateTime'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      vmResourceId: pulumi.decodeOptionalInput(
        map['vmResourceId'],
        pulumi.decodeString,
      ),
      workerGroupName: pulumi.decodeOptionalInput(
        map['workerGroupName'],
        pulumi.decodeString,
      ),
      workerId: pulumi.decodeOptionalInput(
        map['workerId'],
        pulumi.decodeString,
      ),
      workerName: pulumi.decodeOptionalInput(
        map['workerName'],
        pulumi.decodeString,
      ),
      workerType: pulumi.decodeOptionalInput(
        map['workerType'],
        pulumi.decodeString,
      ),
    );
  }
}
