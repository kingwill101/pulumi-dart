// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConfigurationAzureSecurityBaseline({
  /// The assignment type of the azure security baseline. Possible values are `ApplyAndAutoCorrect`, `ApplyAndMonitor`, `Audit` and `DeployAndAutoCorrect`. Defaults to `ApplyAndAutoCorrect`.
  final pulumi.Input<String?>? assignmentType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'assignmentType': ?assignmentType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assignmentType: pulumi.decodeOptionalInput(
        map['assignmentType'],
        pulumi.decodeString,
      ),
    );
  }
}
