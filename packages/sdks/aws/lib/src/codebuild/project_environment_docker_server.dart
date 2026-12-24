// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProjectEnvironmentDockerServer({
  /// Compute type for the Docker server. Valid values: `BUILD_GENERAL1_SMALL`, `BUILD_GENERAL1_MEDIUM`, `BUILD_GENERAL1_LARGE`, `BUILD_GENERAL1_XLARGE`, and `BUILD_GENERAL1_2XLARGE`.
  required final pulumi.Input<String> computeType,

  /// List of security group IDs to assign to the Docker server.
  final pulumi.Input<List<String>?>? securityGroupIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'computeType': computeType,
      'securityGroupIds': ?securityGroupIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      computeType: pulumi.decodeInput(map['computeType'], pulumi.decodeString),
      securityGroupIds: pulumi.decodeOptionalInput(
        map['securityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
