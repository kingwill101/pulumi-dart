// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feed_details_azure_mdm_intune_settings_authentication.dart';

class const FeedDetailsAzureMdmIntuneSettings({
  /// API Auth Endpoint.
  final pulumi.Input<String?>? authEndpoint,

  /// Microsoft OAuth 2.0 client credentials grant.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsAzureMdmIntuneSettingsAuthentication?>?
  authentication,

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
            FeedDetailsAzureMdmIntuneSettingsAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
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
        FeedDetailsAzureMdmIntuneSettingsAuthentication.fromMap,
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
