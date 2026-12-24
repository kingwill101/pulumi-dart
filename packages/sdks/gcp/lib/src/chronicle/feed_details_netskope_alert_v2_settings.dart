// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feed_details_netskope_alert_v2_settings_authentication.dart';

class const FeedDetailsNetskopeAlertV2Settings({
  /// HTTP header based authentication.
  final pulumi.Input<FeedDetailsNetskopeAlertV2SettingsAuthentication?>?
  authentication,

  /// Content Category.
  final pulumi.Input<String?>? contentCategory,

  /// Content type.
  final pulumi.Input<List<String>?>? contentTypes,

  /// API Hostname.
  final pulumi.Input<String?>? hostname,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsNetskopeAlertV2SettingsAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'contentCategory': ?contentCategory,
      'contentTypes': ?contentTypes,
      'hostname': ?hostname,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeOptionalObjectInput(
        map['authentication'],
        FeedDetailsNetskopeAlertV2SettingsAuthentication.fromMap,
      ),
      contentCategory: pulumi.decodeOptionalInput(
        map['contentCategory'],
        pulumi.decodeString,
      ),
      contentTypes: pulumi.decodeOptionalInput(
        map['contentTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
    );
  }
}
