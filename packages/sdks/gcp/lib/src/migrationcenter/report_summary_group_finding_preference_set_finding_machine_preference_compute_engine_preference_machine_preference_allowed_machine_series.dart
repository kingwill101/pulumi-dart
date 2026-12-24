// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ReportSummaryGroupFindingPreferenceSetFindingMachinePreferenceComputeEnginePreferenceMachinePreferenceAllowedMachineSeries({
  /// (Output)
  /// Code to identify VMware Engine node series, e.g. "ve1-standard-72". Based
  /// on the displayName of
  /// cloud.google.com/vmware-engine/docs/reference/rest/v1/projects.locations.nodeTypes
  final pulumi.Input<String?>? code,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'code': ?code};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeOptionalInput(map['code'], pulumi.decodeString),
    );
  }
}
