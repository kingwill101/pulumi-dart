// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FloorsettingFilterConfigPiAndJailbreakFilterSettings({
  /// Possible values:
  /// LOW_AND_ABOVE
  /// MEDIUM_AND_ABOVE
  /// HIGH
  final pulumi.Input<String?>? confidenceLevel,

  /// Tells whether Prompt injection and Jailbreak filter is enabled or
  /// disabled.
  /// Possible values:
  /// ENABLED
  /// DISABLED
  final pulumi.Input<String?>? filterEnforcement,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'confidenceLevel': ?confidenceLevel,
      'filterEnforcement': ?filterEnforcement,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      confidenceLevel: pulumi.decodeOptionalInput(
        map['confidenceLevel'],
        pulumi.decodeString,
      ),
      filterEnforcement: pulumi.decodeOptionalInput(
        map['filterEnforcement'],
        pulumi.decodeString,
      ),
    );
  }
}
