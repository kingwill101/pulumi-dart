// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_casb_integration_google_cloud_platform_google_cloud_platform_service_account.dart';

class const ZeroTrustCasbIntegrationGoogleCloudPlatform({
  /// Authenticate with a service account key.
  final pulumi.Input<
    ZeroTrustCasbIntegrationGoogleCloudPlatformGoogleCloudPlatformServiceAccount?
  >?
  googleCloudPlatformServiceAccount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'googleCloudPlatformServiceAccount':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustCasbIntegrationGoogleCloudPlatformGoogleCloudPlatformServiceAccount,
            Map<String, dynamic>
          >(googleCloudPlatformServiceAccount, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      googleCloudPlatformServiceAccount: pulumi.decodeOptionalObjectInput(
        map['googleCloudPlatformServiceAccount'],
        ZeroTrustCasbIntegrationGoogleCloudPlatformGoogleCloudPlatformServiceAccount
            .fromMap,
      ),
    );
  }
}
