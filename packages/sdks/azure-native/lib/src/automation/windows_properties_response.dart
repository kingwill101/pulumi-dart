// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Windows specific update configuration.
class const WindowsPropertiesResponse({
  /// KB numbers excluded from the software update configuration.
  final pulumi.Input<List<String>?>? excludedKbNumbers,

  /// KB numbers included from the software update configuration.
  final pulumi.Input<List<String>?>? includedKbNumbers,

  /// Update classification included in the software update configuration. A comma separated string with required values
  final pulumi.Input<String?>? includedUpdateClassifications,

  /// Reboot setting for the software update configuration.
  final pulumi.Input<String?>? rebootSetting,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludedKbNumbers': ?excludedKbNumbers,
      'includedKbNumbers': ?includedKbNumbers,
      'includedUpdateClassifications': ?includedUpdateClassifications,
      'rebootSetting': ?rebootSetting,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludedKbNumbers: pulumi.decodeOptionalInput(
        map['excludedKbNumbers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      includedKbNumbers: pulumi.decodeOptionalInput(
        map['includedKbNumbers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      includedUpdateClassifications: pulumi.decodeOptionalInput(
        map['includedUpdateClassifications'],
        pulumi.decodeString,
      ),
      rebootSetting: pulumi.decodeOptionalInput(
        map['rebootSetting'],
        pulumi.decodeString,
      ),
    );
  }
}
