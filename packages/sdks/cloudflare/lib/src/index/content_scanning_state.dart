// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ContentScanning resources.
class const ContentScanningState({
  /// Defines the last modification date (ISO 8601) of the Content Scanning status.
  final pulumi.Input<String?>? modified,

  /// The status value for Content Scanning.
  /// Available values: "enabled", "disabled".
  final pulumi.Input<String?>? value,

  /// Defines an identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'modified': ?modified,
      'value': ?value,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      modified: pulumi.decodeOptionalInput(
        map['modified'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
