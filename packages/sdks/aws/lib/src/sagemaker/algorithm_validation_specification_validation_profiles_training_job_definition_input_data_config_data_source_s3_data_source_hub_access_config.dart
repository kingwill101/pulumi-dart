// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AlgorithmValidationSpecificationValidationProfilesTrainingJobDefinitionInputDataConfigDataSourceS3DataSourceHubAccessConfig({
  /// ARN of the SageMaker AI Hub content.
  final pulumi.Input<String?>? hubContentArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'hubContentArn': ?hubContentArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hubContentArn: pulumi.decodeOptionalInput(
        map['hubContentArn'],
        pulumi.decodeString,
      ),
    );
  }
}
