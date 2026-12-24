// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'patch_settings_response_status.dart';

/// Specifies the windows configuration for update management.
class const OSProfileResponseWindowsConfiguration({
  /// Specifies the assessment mode.
  final pulumi.Input<String?>? assessmentMode,

  /// Captures the hotpatch capability enrollment intent of the customers, which enables customers to patch their Windows machines without requiring a reboot.
  final pulumi.Input<bool?>? enableHotpatching,

  /// Specifies the patch mode.
  final pulumi.Input<String?>? patchMode,

  /// Status of the hotpatch capability enrollment or disenrollment.
  required final pulumi.Input<PatchSettingsResponseStatus> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assessmentMode': ?assessmentMode,
      'enableHotpatching': ?enableHotpatching,
      'patchMode': ?patchMode,
      'status':
          pulumi.Input.mapInputValue<
            PatchSettingsResponseStatus,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assessmentMode: pulumi.decodeOptionalInput(
        map['assessmentMode'],
        pulumi.decodeString,
      ),
      enableHotpatching: pulumi.decodeOptionalInput(
        map['enableHotpatching'],
        pulumi.decodeBool,
      ),
      patchMode: pulumi.decodeOptionalInput(
        map['patchMode'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeObjectInput(
        map['status'],
        PatchSettingsResponseStatus.fromMap,
      ),
    );
  }
}
