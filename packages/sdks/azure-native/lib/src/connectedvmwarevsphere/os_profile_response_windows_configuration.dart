// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the windows configuration for update management.
class const OsProfileResponseWindowsConfiguration({
  /// Specifies the assessment mode.
  final pulumi.Input<String?>? assessmentMode,

  /// Specifies the patch mode.
  final pulumi.Input<String?>? patchMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assessmentMode': ?assessmentMode,
      'patchMode': ?patchMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assessmentMode: pulumi.decodeOptionalInput(
        map['assessmentMode'],
        pulumi.decodeString,
      ),
      patchMode: pulumi.decodeOptionalInput(
        map['patchMode'],
        pulumi.decodeString,
      ),
    );
  }
}
