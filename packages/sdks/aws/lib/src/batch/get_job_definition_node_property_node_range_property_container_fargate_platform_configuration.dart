// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetJobDefinitionNodePropertyNodeRangePropertyContainerFargatePlatformConfiguration({
  /// AWS Fargate platform version where the jobs are running. A platform version is specified only for jobs that are running on Fargate resources.
  required final pulumi.Input<String> platformVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'platformVersion': platformVersion};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      platformVersion: pulumi.decodeInput(
        map['platformVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
