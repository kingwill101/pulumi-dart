// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defender Cloud Security Posture Management (CSPM) service information.
class const DefenderCspmInformationResponse({
  /// Indicates whether the service is enabled.
  required final pulumi.Input<String> enablementStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enablementStatus': enablementStatus};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enablementStatus: pulumi.decodeInput(
        map['enablementStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
