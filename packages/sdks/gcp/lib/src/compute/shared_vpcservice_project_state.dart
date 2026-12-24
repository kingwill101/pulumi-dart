// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering SharedVPCServiceProject resources.
class const SharedVPCServiceProjectState({
  /// The deletion policy for the shared VPC service. Setting ABANDON allows the resource to be abandoned rather than deleted. Possible values are: "ABANDON".
  final pulumi.Input<String?>? deletionPolicy,

  /// The ID of a host project to associate.
  final pulumi.Input<String?>? hostProject,

  /// The ID of the project that will serve as a Shared VPC service project.
  final pulumi.Input<String?>? serviceProject,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'hostProject': ?hostProject,
      'serviceProject': ?serviceProject,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      hostProject: pulumi.decodeOptionalInput(
        map['hostProject'],
        pulumi.decodeString,
      ),
      serviceProject: pulumi.decodeOptionalInput(
        map['serviceProject'],
        pulumi.decodeString,
      ),
    );
  }
}
