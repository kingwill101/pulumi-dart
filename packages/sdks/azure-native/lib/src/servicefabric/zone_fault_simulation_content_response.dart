// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fault_simulation_constraints_response.dart';

/// Parameters for Zone Fault Simulation action.
class const ZoneFaultSimulationContentResponse({
  /// Constraints for Fault Simulation action.
  final pulumi.Input<FaultSimulationConstraintsResponse?>? constraints,

  /// The kind of fault simulation.
  /// Expected value is 'Zone'.
  required final pulumi.Input<String> faultKind,

  /// Force the action to go through without any check on the cluster.
  final pulumi.Input<bool?>? force,

  /// Indicates the zones of the fault simulation.
  final pulumi.Input<List<String>?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'constraints':
          ?pulumi.Input.mapOptionalInputValue<
            FaultSimulationConstraintsResponse,
            Map<String, dynamic>
          >(constraints, (value) => value.toMap()),
      'faultKind': faultKind,
      'force': ?force,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      constraints: pulumi.decodeOptionalObjectInput(
        map['constraints'],
        FaultSimulationConstraintsResponse.fromMap,
      ),
      faultKind: pulumi.decodeInput(map['faultKind'], pulumi.decodeString),
      force: pulumi.decodeOptionalInput(map['force'], pulumi.decodeBool),
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
