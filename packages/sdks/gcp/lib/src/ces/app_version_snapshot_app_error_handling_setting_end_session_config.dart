// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppVersionSnapshotAppErrorHandlingSettingEndSessionConfig({
  /// (Output)
  /// Whether to escalate the session in EndSession. If session is escalated,
  /// metadata in EndSession will contain sessionEscalated = true.
  final pulumi.Input<bool?>? escalateSession,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'escalateSession': ?escalateSession};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      escalateSession: pulumi.decodeOptionalInput(
        map['escalateSession'],
        pulumi.decodeBool,
      ),
    );
  }
}
