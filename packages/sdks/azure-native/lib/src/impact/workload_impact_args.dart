// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workload_impact_properties.dart';

/// {@template pulumi_impact_workload_impact_args_doc}
/// The set of arguments for WorkloadImpact.
/// {@endtemplate}
/// {@macro pulumi_impact_workload_impact_args_doc}
class const WorkloadImpactArgs({
  /// The resource-specific properties for this resource.
  final pulumi.Input<WorkloadImpactProperties?>? properties,

  /// workloadImpact resource
  final pulumi.Input<String?>? workloadImpactName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            WorkloadImpactProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'workloadImpactName': ?workloadImpactName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        WorkloadImpactProperties.fromMap,
      ),
      workloadImpactName: pulumi.decodeOptionalInput(
        map['workloadImpactName'],
        pulumi.decodeString,
      ),
    );
  }
}
