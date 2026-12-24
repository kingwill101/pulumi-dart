// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const HyperParameterTuningJobTrainingJobDefinitionInputDataConfigDataSourceS3DataSourceHubAccessConfig({
  /// Hub content ARN.
  required final pulumi.Input<String> hubContentArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'hubContentArn': hubContentArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hubContentArn: pulumi.decodeInput(
        map['hubContentArn'],
        pulumi.decodeString,
      ),
    );
  }
}
