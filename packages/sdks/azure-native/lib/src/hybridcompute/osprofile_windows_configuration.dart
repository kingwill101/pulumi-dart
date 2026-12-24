// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the windows configuration for update management.
class const OSProfileWindowsConfiguration({
  /// Specifies the assessment mode.
  final pulumi.Input<dynamic>? assessmentMode,

  /// Captures the hotpatch capability enrollment intent of the customers, which enables customers to patch their Windows machines without requiring a reboot.
  final pulumi.Input<bool?>? enableHotpatching,

  /// Specifies the patch mode.
  final pulumi.Input<dynamic>? patchMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assessmentMode': ?assessmentMode,
      'enableHotpatching': ?enableHotpatching,
      'patchMode': ?patchMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assessmentMode: pulumi.decodeOptionalInput(
        map['assessmentMode'],
        (value) => value,
      ),
      enableHotpatching: pulumi.decodeOptionalInput(
        map['enableHotpatching'],
        pulumi.decodeBool,
      ),
      patchMode: pulumi.decodeOptionalInput(map['patchMode'], (value) => value),
    );
  }
}
