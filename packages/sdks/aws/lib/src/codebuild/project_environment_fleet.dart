// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProjectEnvironmentFleet({
  /// Compute fleet ARN for the build project.
  final pulumi.Input<String?>? fleetArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'fleetArn': ?fleetArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fleetArn: pulumi.decodeOptionalInput(
        map['fleetArn'],
        pulumi.decodeString,
      ),
    );
  }
}
