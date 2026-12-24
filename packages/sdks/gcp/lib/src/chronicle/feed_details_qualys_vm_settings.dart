// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feed_details_qualys_vm_settings_authentication.dart';

class const FeedDetailsQualysVmSettings({
  /// Info for username and secret based authentication.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsQualysVmSettingsAuthentication?>?
  authentication,

  /// API Hostname.
  final pulumi.Input<String?>? hostname,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsQualysVmSettingsAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'hostname': ?hostname,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeOptionalObjectInput(
        map['authentication'],
        FeedDetailsQualysVmSettingsAuthentication.fromMap,
      ),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
    );
  }
}
