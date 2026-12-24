// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feed_details_azure_ad_context_settings_authentication.dart';

class const FeedDetailsAzureAdContextSettings({
  /// API Auth Endpoint.
  final pulumi.Input<String?>? authEndpoint,

  /// Microsoft OAuth 2.0 client credentials grant.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsAzureAdContextSettingsAuthentication?>?
  authentication,

  /// API Hostname.
  final pulumi.Input<String?>? hostname,

  /// Whether to retrieve device information in user context.
  final pulumi.Input<bool?>? retrieveDevices,

  /// Whether to retrieve group information in user context.
  final pulumi.Input<bool?>? retrieveGroups,

  /// Tenant ID.
  final pulumi.Input<String?>? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authEndpoint': ?authEndpoint,
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsAzureAdContextSettingsAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'hostname': ?hostname,
      'retrieveDevices': ?retrieveDevices,
      'retrieveGroups': ?retrieveGroups,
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
        FeedDetailsAzureAdContextSettingsAuthentication.fromMap,
      ),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      retrieveDevices: pulumi.decodeOptionalInput(
        map['retrieveDevices'],
        pulumi.decodeBool,
      ),
      retrieveGroups: pulumi.decodeOptionalInput(
        map['retrieveGroups'],
        pulumi.decodeBool,
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
