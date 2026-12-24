// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of ProjectFleet
class const ProjectFleetResponse({
  /// &lt;p&gt;Specifies the compute fleet ARN for the build project.&lt;/p&gt;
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
