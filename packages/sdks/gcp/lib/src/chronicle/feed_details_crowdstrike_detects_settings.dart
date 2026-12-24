// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feed_details_crowdstrike_detects_settings_authentication.dart';

class const FeedDetailsCrowdstrikeDetectsSettings({
  /// OAuth 2.0 client credentials grant. See https://tools.ietf.org/html/rfc6749.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsCrowdstrikeDetectsSettingsAuthentication?>?
  authentication,

  /// API Hostname.
  final pulumi.Input<String?>? hostname,

  /// Ingestion Type.
  /// Possible values:
  /// BRING_ONLY_NEW_DETECTIONS
  /// BRING_ALL_DETECTIONS
  final pulumi.Input<String?>? ingestionType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsCrowdstrikeDetectsSettingsAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'hostname': ?hostname,
      'ingestionType': ?ingestionType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeOptionalObjectInput(
        map['authentication'],
        FeedDetailsCrowdstrikeDetectsSettingsAuthentication.fromMap,
      ),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      ingestionType: pulumi.decodeOptionalInput(
        map['ingestionType'],
        pulumi.decodeString,
      ),
    );
  }
}
