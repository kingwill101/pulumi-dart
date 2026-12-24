// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AlgorithmValidationSpecificationValidationProfilesTrainingJobDefinitionInputDataConfigDataSourceS3DataSourceModelAccessConfig({
  /// Whether to accept the model end-user license agreement.
  final pulumi.Input<bool?>? acceptEula,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'acceptEula': ?acceptEula};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceptEula: pulumi.decodeOptionalInput(
        map['acceptEula'],
        pulumi.decodeBool,
      ),
    );
  }
}
