// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Exit code from a tool execution.
class const ToolExitCode({
  /// Tool execution exit code. A value of 0 means that the execution was successful. - In response: always set - In create/update request: always set
  final pulumi.Input<int?>? number,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'number': ?number};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      number: pulumi.decodeOptionalInput(map['number'], pulumi.decodeInt),
    );
  }
}
