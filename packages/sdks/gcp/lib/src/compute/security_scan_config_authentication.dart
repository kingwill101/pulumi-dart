// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_scan_config_authentication_custom_account.dart';
import 'security_scan_config_authentication_google_account.dart';

class const SecurityScanConfigAuthentication({
  /// Describes authentication configuration that uses a custom account.
  /// Structure is documented below.
  final pulumi.Input<SecurityScanConfigAuthenticationCustomAccount?>?
  customAccount,

  /// Describes authentication configuration that uses a Google account.
  /// Structure is documented below.
  final pulumi.Input<SecurityScanConfigAuthenticationGoogleAccount?>?
  googleAccount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customAccount':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityScanConfigAuthenticationCustomAccount,
            Map<String, dynamic>
          >(customAccount, (value) => value.toMap()),
      'googleAccount':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityScanConfigAuthenticationGoogleAccount,
            Map<String, dynamic>
          >(googleAccount, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customAccount: pulumi.decodeOptionalObjectInput(
        map['customAccount'],
        SecurityScanConfigAuthenticationCustomAccount.fromMap,
      ),
      googleAccount: pulumi.decodeOptionalObjectInput(
        map['googleAccount'],
        SecurityScanConfigAuthenticationGoogleAccount.fromMap,
      ),
    );
  }
}
