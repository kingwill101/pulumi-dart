// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feed_details_service_now_cmdb_settings_authentication.dart';

class const FeedDetailsServiceNowCmdbSettings({
  /// Info for username and secret based authentication.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsServiceNowCmdbSettingsAuthentication?>?
  authentication,

  /// Feedname.
  final pulumi.Input<String?>? feedname,

  /// API Hostname.
  final pulumi.Input<String?>? hostname,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsServiceNowCmdbSettingsAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'feedname': ?feedname,
      'hostname': ?hostname,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeOptionalObjectInput(
        map['authentication'],
        FeedDetailsServiceNowCmdbSettingsAuthentication.fromMap,
      ),
      feedname: pulumi.decodeOptionalInput(
        map['feedname'],
        pulumi.decodeString,
      ),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
    );
  }
}
