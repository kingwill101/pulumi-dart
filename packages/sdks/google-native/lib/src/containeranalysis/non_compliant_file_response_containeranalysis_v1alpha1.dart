// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Details about files that caused a compliance check to fail.
class const NonCompliantFileResponseContaineranalysisV1alpha1({
  /// Command to display the non-compliant files.
  required final pulumi.Input<String> displayCommand,

  /// display_command is a single command that can be used to display a list of non compliant files. When there is no such command, we can also iterate a list of non compliant file using 'path'. Empty if `display_command` is set.
  required final pulumi.Input<String> path,

  /// Explains why a file is non compliant for a CIS check.
  required final pulumi.Input<String> reason,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayCommand': displayCommand,
      'path': path,
      'reason': reason,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayCommand: pulumi.decodeInput(
        map['displayCommand'],
        pulumi.decodeString,
      ),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      reason: pulumi.decodeInput(map['reason'], pulumi.decodeString),
    );
  }
}
