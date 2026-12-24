// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_workstations_v1beta_get_workstation_workstations_v1beta_args_doc}
/// Arguments for getWorkstation.
/// {@endtemplate}
/// {@macro pulumi_workstations_v1beta_get_workstation_workstations_v1beta_args_doc}
class const GetWorkstationWorkstationsV1betaArgs({
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> workstationClusterId,
  required final pulumi.Input<String> workstationConfigId,
  required final pulumi.Input<String> workstationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'project': ?project,
      'workstationClusterId': workstationClusterId,
      'workstationConfigId': workstationConfigId,
      'workstationId': workstationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      workstationClusterId: pulumi.decodeInput(
        map['workstationClusterId'],
        pulumi.decodeString,
      ),
      workstationConfigId: pulumi.decodeInput(
        map['workstationConfigId'],
        pulumi.decodeString,
      ),
      workstationId: pulumi.decodeInput(
        map['workstationId'],
        pulumi.decodeString,
      ),
    );
  }
}
