// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feed_details_office365_settings_authentication.dart';

class const FeedDetailsOffice365Settings({
  /// API Auth Endpoint.
  final pulumi.Input<String?>? authEndpoint,

  /// Microsoft OAuth 2.0 client credentials grant.
  final pulumi.Input<FeedDetailsOffice365SettingsAuthentication?>?
  authentication,

  /// Supported office 365 content type.
  /// Possible values:
  /// AUDIT_AZURE_ACTIVE_DIRECTORY
  /// AUDIT_EXCHANGE
  /// AUDIT_SHARE_POINT
  /// AUDIT_GENERAL
  /// DLP_ALL
  final pulumi.Input<String?>? contentType,

  /// API Hostname.
  final pulumi.Input<String?>? hostname,

  /// Tenant ID.
  final pulumi.Input<String?>? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authEndpoint': ?authEndpoint,
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsOffice365SettingsAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'contentType': ?contentType,
      'hostname': ?hostname,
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
        FeedDetailsOffice365SettingsAuthentication.fromMap,
      ),
      contentType: pulumi.decodeOptionalInput(
        map['contentType'],
        pulumi.decodeString,
      ),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
