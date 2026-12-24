// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feed_details_threat_connect_ioc_v3_settings_authentication.dart';

class const FeedDetailsThreatConnectIocV3Settings({
  /// Info for username and secret based authentication.
  final pulumi.Input<FeedDetailsThreatConnectIocV3SettingsAuthentication?>?
  authentication,

  /// Fields
  final pulumi.Input<List<String>?>? fields,

  /// hostname.
  final pulumi.Input<String?>? hostname,

  /// Owners.
  final pulumi.Input<List<String>?>? owners,

  /// Schedule
  final pulumi.Input<int?>? schedule,

  /// ThreatConnect Query Language filter.
  final pulumi.Input<String?>? tqlQuery,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsThreatConnectIocV3SettingsAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'fields': ?fields,
      'hostname': ?hostname,
      'owners': ?owners,
      'schedule': ?schedule,
      'tqlQuery': ?tqlQuery,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeOptionalObjectInput(
        map['authentication'],
        FeedDetailsThreatConnectIocV3SettingsAuthentication.fromMap,
      ),
      fields: pulumi.decodeOptionalInput(
        map['fields'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      owners: pulumi.decodeOptionalInput(
        map['owners'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      schedule: pulumi.decodeOptionalInput(map['schedule'], pulumi.decodeInt),
      tqlQuery: pulumi.decodeOptionalInput(
        map['tqlQuery'],
        pulumi.decodeString,
      ),
    );
  }
}
