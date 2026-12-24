// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_shared_vpcservice_project_shared_vpcservice_project_args_doc}
/// The set of arguments for SharedVPCServiceProject.
/// {@endtemplate}
/// {@macro pulumi_compute_shared_vpcservice_project_shared_vpcservice_project_args_doc}
class const SharedVPCServiceProjectArgs({
  /// The deletion policy for the shared VPC service. Setting ABANDON allows the resource to be abandoned rather than deleted. Possible values are: "ABANDON".
  final pulumi.Input<String?>? deletionPolicy,

  /// The ID of a host project to associate.
  required final pulumi.Input<String> hostProject,

  /// The ID of the project that will serve as a Shared VPC service project.
  required final pulumi.Input<String> serviceProject,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'hostProject': hostProject,
      'serviceProject': serviceProject,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      hostProject: pulumi.decodeInput(map['hostProject'], pulumi.decodeString),
      serviceProject: pulumi.decodeInput(
        map['serviceProject'],
        pulumi.decodeString,
      ),
    );
  }
}
