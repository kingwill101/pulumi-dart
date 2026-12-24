// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ReportSummaryGroupFindingPreferenceSetFindingMachinePreferenceSoleTenancyPreferenceNodeType({
  /// (Output)
  /// Name of the Sole Tenant node. Consult
  /// https://cloud.google.com/compute/docs/nodes/sole-tenant-nodes
  final pulumi.Input<String?>? nodeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'nodeName': ?nodeName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nodeName: pulumi.decodeOptionalInput(
        map['nodeName'],
        pulumi.decodeString,
      ),
    );
  }
}
