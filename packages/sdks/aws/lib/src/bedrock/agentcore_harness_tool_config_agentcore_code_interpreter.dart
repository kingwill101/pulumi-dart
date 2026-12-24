// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreHarnessToolConfigAgentcoreCodeInterpreter({
  /// ARN of the AgentCore code interpreter resource.
  final pulumi.Input<String?>? codeInterpreterArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'codeInterpreterArn': ?codeInterpreterArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      codeInterpreterArn: pulumi.decodeOptionalInput(
        map['codeInterpreterArn'],
        pulumi.decodeString,
      ),
    );
  }
}
