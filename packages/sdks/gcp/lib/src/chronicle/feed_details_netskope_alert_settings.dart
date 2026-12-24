// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feed_details_netskope_alert_settings_authentication.dart';

class const FeedDetailsNetskopeAlertSettings({
  /// HTTP header based authentication.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsNetskopeAlertSettingsAuthentication?>?
  authentication,

  /// Content type.
  final pulumi.Input<String?>? contentType,

  /// Feedname.
  final pulumi.Input<String?>? feedname,

  /// API Hostname.
  final pulumi.Input<String?>? hostname,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsNetskopeAlertSettingsAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'contentType': ?contentType,
      'feedname': ?feedname,
      'hostname': ?hostname,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeOptionalObjectInput(
        map['authentication'],
        FeedDetailsNetskopeAlertSettingsAuthentication.fromMap,
      ),
      contentType: pulumi.decodeOptionalInput(
        map['contentType'],
        pulumi.decodeString,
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
