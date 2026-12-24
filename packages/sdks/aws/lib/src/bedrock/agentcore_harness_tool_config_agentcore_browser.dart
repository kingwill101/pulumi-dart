// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreHarnessToolConfigAgentcoreBrowser({
  /// ARN of the AgentCore browser resource.
  final pulumi.Input<String?>? browserArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'browserArn': ?browserArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      browserArn: pulumi.decodeOptionalInput(
        map['browserArn'],
        pulumi.decodeString,
      ),
    );
  }
}
