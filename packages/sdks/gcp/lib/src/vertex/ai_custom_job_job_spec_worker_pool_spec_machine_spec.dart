// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_custom_job_job_spec_worker_pool_spec_machine_spec_reservation_affinity.dart';

class const AiCustomJobJobSpecWorkerPoolSpecMachineSpec({
  /// The number of accelerators to attach to the machine.
  final pulumi.Input<int?>? acceleratorCount,

  /// The type of accelerator(s) that may be attached to the machine.
  final pulumi.Input<String?>? acceleratorType,

  /// The type of the machine.
  final pulumi.Input<String?>? machineType,

  /// Configuration for using robust to failure reservation.
  /// Structure is documented below.
  final pulumi.Input<
    AiCustomJobJobSpecWorkerPoolSpecMachineSpecReservationAffinity?
  >?
  reservationAffinity,

  /// The topology of the TPUs.
  final pulumi.Input<String?>? tpuTopology,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceleratorCount': ?acceleratorCount,
      'acceleratorType': ?acceleratorType,
      'machineType': ?machineType,
      'reservationAffinity':
          ?pulumi.Input.mapOptionalInputValue<
            AiCustomJobJobSpecWorkerPoolSpecMachineSpecReservationAffinity,
            Map<String, dynamic>
          >(reservationAffinity, (value) => value.toMap()),
      'tpuTopology': ?tpuTopology,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceleratorCount: pulumi.decodeOptionalInput(
        map['acceleratorCount'],
        pulumi.decodeInt,
      ),
      acceleratorType: pulumi.decodeOptionalInput(
        map['acceleratorType'],
        pulumi.decodeString,
      ),
      machineType: pulumi.decodeOptionalInput(
        map['machineType'],
        pulumi.decodeString,
      ),
      reservationAffinity: pulumi.decodeOptionalObjectInput(
        map['reservationAffinity'],
        AiCustomJobJobSpecWorkerPoolSpecMachineSpecReservationAffinity.fromMap,
      ),
      tpuTopology: pulumi.decodeOptionalInput(
        map['tpuTopology'],
        pulumi.decodeString,
      ),
    );
  }
}
