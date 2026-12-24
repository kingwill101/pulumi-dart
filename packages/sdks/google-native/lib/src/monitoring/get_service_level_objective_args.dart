// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_monitoring_v3_get_service_level_objective_args_doc}
/// Arguments for getServiceLevelObjective.
/// {@endtemplate}
/// {@macro pulumi_monitoring_v3_get_service_level_objective_args_doc}
class const GetServiceLevelObjectiveArgs({
  required final pulumi.Input<String> serviceId,
  required final pulumi.Input<String> serviceLevelObjectiveId,
  required final pulumi.Input<String> v3Id,
  required final pulumi.Input<String> v3Id1,
  final pulumi.Input<String?>? view,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'serviceId': serviceId,
      'serviceLevelObjectiveId': serviceLevelObjectiveId,
      'v3Id': v3Id,
      'v3Id1': v3Id1,
      'view': ?view,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serviceId: pulumi.decodeInput(map['serviceId'], pulumi.decodeString),
      serviceLevelObjectiveId: pulumi.decodeInput(
        map['serviceLevelObjectiveId'],
        pulumi.decodeString,
      ),
      v3Id: pulumi.decodeInput(map['v3Id'], pulumi.decodeString),
      v3Id1: pulumi.decodeInput(map['v3Id1'], pulumi.decodeString),
      view: pulumi.decodeOptionalInput(map['view'], pulumi.decodeString),
    );
  }
}
