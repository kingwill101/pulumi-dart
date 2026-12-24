// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const HyperParameterTuningJobTrainingJobDefinitionInputDataConfigDataSourceS3DataSourceModelAccessConfig({
  /// Whether to accept model EULA. Value must be `true`.
  required final pulumi.Input<bool> acceptEula,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'acceptEula': acceptEula};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceptEula: pulumi.decodeInput(map['acceptEula'], pulumi.decodeBool),
    );
  }
}
