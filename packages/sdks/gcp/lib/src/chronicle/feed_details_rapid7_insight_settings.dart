// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feed_details_rapid7_insight_settings_authentication.dart';

class const FeedDetailsRapid7InsightSettings({
  /// HTTP header based authentication.
  final pulumi.Input<FeedDetailsRapid7InsightSettingsAuthentication?>?
  authentication,

  /// Rapid7 API endpoint. Should be "vulnerabilities" or "assets".
  final pulumi.Input<String?>? endpoint,

  /// API Hostname.
  final pulumi.Input<String?>? hostname,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsRapid7InsightSettingsAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'endpoint': ?endpoint,
      'hostname': ?hostname,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeOptionalObjectInput(
        map['authentication'],
        FeedDetailsRapid7InsightSettingsAuthentication.fromMap,
      ),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
    );
  }
}
