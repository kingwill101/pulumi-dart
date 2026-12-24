// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feed_details_qualys_scan_settings_authentication.dart';

class const FeedDetailsQualysScanSettings({
  /// Supported Qualys Scan api type.
  /// Possible values:
  /// SCAN_SUMMARY_OUTPUT
  /// SCAN_COMPLIANCE_OUTPUT
  /// SCAN_COMPLIANCE_CONTROL_OUTPUT
  final pulumi.Input<String?>? apiType,

  /// Info for username and secret based authentication.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsQualysScanSettingsAuthentication?>?
  authentication,

  /// Hostname.
  final pulumi.Input<String?>? hostname,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiType': ?apiType,
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsQualysScanSettingsAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'hostname': ?hostname,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiType: pulumi.decodeOptionalInput(map['apiType'], pulumi.decodeString),
      authentication: pulumi.decodeOptionalObjectInput(
        map['authentication'],
        FeedDetailsQualysScanSettingsAuthentication.fromMap,
      ),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
    );
  }
}
