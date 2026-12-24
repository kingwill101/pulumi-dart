// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Details for an outcome with an INCONCLUSIVE outcome summary.
class const InconclusiveDetailResponse({
  /// If the end user aborted the test execution before a pass or fail could be determined. For example, the user pressed ctrl-c which sent a kill signal to the test runner while the test was running.
  required final pulumi.Input<bool> abortedByUser,

  /// If results are being provided to the user in certain cases of infrastructure failures
  required final pulumi.Input<bool> hasErrorLogs,

  /// If the test runner could not determine success or failure because the test depends on a component other than the system under test which failed. For example, a mobile test requires provisioning a device where the test executes, and that provisioning can fail.
  required final pulumi.Input<bool> infrastructureFailure,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'abortedByUser': abortedByUser,
      'hasErrorLogs': hasErrorLogs,
      'infrastructureFailure': infrastructureFailure,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      abortedByUser: pulumi.decodeInput(
        map['abortedByUser'],
        pulumi.decodeBool,
      ),
      hasErrorLogs: pulumi.decodeInput(map['hasErrorLogs'], pulumi.decodeBool),
      infrastructureFailure: pulumi.decodeInput(
        map['infrastructureFailure'],
        pulumi.decodeBool,
      ),
    );
  }
}
