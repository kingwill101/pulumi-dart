// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TrainingJobInputDataConfigDataSourceS3DataSourceModelAccessConfig({
  /// Whether to accept the model EULA.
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
