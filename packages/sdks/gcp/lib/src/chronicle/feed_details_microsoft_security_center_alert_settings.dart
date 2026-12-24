// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feed_details_microsoft_security_center_alert_settings_authentication.dart';

class const FeedDetailsMicrosoftSecurityCenterAlertSettings({
  /// API Auth Endpoint.
  final pulumi.Input<String?>? authEndpoint,

  /// Microsoft OAuth 2.0 client credentials grant.
  /// Structure is documented below.
  final pulumi.Input<
    FeedDetailsMicrosoftSecurityCenterAlertSettingsAuthentication?
  >?
  authentication,

  /// API Hostname.
  final pulumi.Input<String?>? hostname,

  /// Subscription ID of the Microsoft security center alert settings alert.
  final pulumi.Input<String?>? subscriptionId,

  /// Tenant ID.
  final pulumi.Input<String?>? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authEndpoint': ?authEndpoint,
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsMicrosoftSecurityCenterAlertSettingsAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'hostname': ?hostname,
      'subscriptionId': ?subscriptionId,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authEndpoint: pulumi.decodeOptionalInput(
        map['authEndpoint'],
        pulumi.decodeString,
      ),
      authentication: pulumi.decodeOptionalObjectInput(
        map['authentication'],
        FeedDetailsMicrosoftSecurityCenterAlertSettingsAuthentication.fromMap,
      ),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      subscriptionId: pulumi.decodeOptionalInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
