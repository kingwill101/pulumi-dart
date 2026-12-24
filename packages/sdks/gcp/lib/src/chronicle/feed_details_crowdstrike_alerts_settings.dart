// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feed_details_crowdstrike_alerts_settings_authentication.dart';

class const FeedDetailsCrowdstrikeAlertsSettings({
  /// OAuth 2.0 client credentials grant. See https://tools.ietf.org/html/rfc6749.
  /// Structure is documented below.
  required final pulumi.Input<
    FeedDetailsCrowdstrikeAlertsSettingsAuthentication
  >
  authentication,

  /// API Hostname.
  required final pulumi.Input<String> hostname,

  /// Ingestion Type.
  /// Possible values:
  /// BRING_ALL_ALERTS
  /// BRING_ONLY_NEW_ALERTS
  final pulumi.Input<String?>? ingestionType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          pulumi.Input.mapInputValue<
            FeedDetailsCrowdstrikeAlertsSettingsAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'hostname': hostname,
      'ingestionType': ?ingestionType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeObjectInput(
        map['authentication'],
        FeedDetailsCrowdstrikeAlertsSettingsAuthentication.fromMap,
      ),
      hostname: pulumi.decodeInput(map['hostname'], pulumi.decodeString),
      ingestionType: pulumi.decodeOptionalInput(
        map['ingestionType'],
        pulumi.decodeString,
      ),
    );
  }
}
