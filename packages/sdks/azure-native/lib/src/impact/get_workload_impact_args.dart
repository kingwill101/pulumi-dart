// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_impact_get_workload_impact_args_doc}
/// Arguments for getWorkloadImpact.
/// {@endtemplate}
/// {@macro pulumi_impact_get_workload_impact_args_doc}
class const GetWorkloadImpactArgs({
  /// workloadImpact resource
  required final pulumi.Input<String> workloadImpactName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'workloadImpactName': workloadImpactName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      workloadImpactName: pulumi.decodeInput(
        map['workloadImpactName'],
        pulumi.decodeString,
      ),
    );
  }
}
