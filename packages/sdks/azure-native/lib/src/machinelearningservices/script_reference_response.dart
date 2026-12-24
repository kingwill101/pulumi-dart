// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Script reference
class const ScriptReferenceResponse({
  /// Optional command line arguments passed to the script to run.
  final pulumi.Input<String?>? scriptArguments,

  /// The location of scripts in the mounted volume.
  final pulumi.Input<String?>? scriptData,

  /// The storage source of the script: inline, workspace.
  final pulumi.Input<String?>? scriptSource,

  /// Optional time period passed to timeout command.
  final pulumi.Input<String?>? timeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'scriptArguments': ?scriptArguments,
      'scriptData': ?scriptData,
      'scriptSource': ?scriptSource,
      'timeout': ?timeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scriptArguments: pulumi.decodeOptionalInput(
        map['scriptArguments'],
        pulumi.decodeString,
      ),
      scriptData: pulumi.decodeOptionalInput(
        map['scriptData'],
        pulumi.decodeString,
      ),
      scriptSource: pulumi.decodeOptionalInput(
        map['scriptSource'],
        pulumi.decodeString,
      ),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeString),
    );
  }
}
