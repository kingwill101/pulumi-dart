// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppVersionSnapshotAgentTransferRuleDeterministicTransferPythonCodeCondition({
  /// (Output)
  /// The Python code to execute for the tool.
  final pulumi.Input<String?>? pythonCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'pythonCode': ?pythonCode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pythonCode: pulumi.decodeOptionalInput(
        map['pythonCode'],
        pulumi.decodeString,
      ),
    );
  }
}
