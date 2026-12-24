// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FloorsettingFilterConfigSdpSettingsBasicConfig({
  /// Tells whether the Sensitive Data Protection basic config is enabled or
  /// disabled.
  /// Possible values:
  /// ENABLED
  /// DISABLED
  final pulumi.Input<String?>? filterEnforcement,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'filterEnforcement': ?filterEnforcement};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filterEnforcement: pulumi.decodeOptionalInput(
        map['filterEnforcement'],
        pulumi.decodeString,
      ),
    );
  }
}
