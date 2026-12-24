// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Information about a Linux OS.
class const LinuxOsInfoResponse({
  /// The state of the Linux OS (i.e. NonDeprovisioned, DeprovisionRequested, DeprovisionApplied).
  final pulumi.Input<String?>? linuxOsState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'linuxOsState': ?linuxOsState};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      linuxOsState: pulumi.decodeOptionalInput(
        map['linuxOsState'],
        pulumi.decodeString,
      ),
    );
  }
}
