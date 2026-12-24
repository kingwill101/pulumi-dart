// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_assuredworkloads_v1beta1_get_workload_assuredworkloads_v1beta1_args_doc}
/// Arguments for getWorkload.
/// {@endtemplate}
/// {@macro pulumi_assuredworkloads_v1beta1_get_workload_assuredworkloads_v1beta1_args_doc}
class const GetWorkloadAssuredworkloadsV1beta1Args({
  required final pulumi.Input<String> location,
  required final pulumi.Input<String> organizationId,
  required final pulumi.Input<String> workloadId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'organizationId': organizationId,
      'workloadId': workloadId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      workloadId: pulumi.decodeInput(map['workloadId'], pulumi.decodeString),
    );
  }
}
