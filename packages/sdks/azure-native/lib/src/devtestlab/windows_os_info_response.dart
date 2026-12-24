// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Information about a Windows OS.
class const WindowsOsInfoResponse({
  /// The state of the Windows OS (i.e. NonSysprepped, SysprepRequested, SysprepApplied).
  final pulumi.Input<String?>? windowsOsState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'windowsOsState': ?windowsOsState};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      windowsOsState: pulumi.decodeOptionalInput(
        map['windowsOsState'],
        pulumi.decodeString,
      ),
    );
  }
}
