// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_account_websecurityscanner_v1beta.dart';
import 'google_account_websecurityscanner_v1beta.dart';
import 'iap_credential_websecurityscanner_v1beta.dart';

/// Scan authentication configuration.
class const AuthenticationWebsecurityscannerV1beta({
  /// Authentication using a custom account.
  final pulumi.Input<CustomAccountWebsecurityscannerV1beta?>? customAccount,

  /// Authentication using a Google account.
  final pulumi.Input<GoogleAccountWebsecurityscannerV1beta?>? googleAccount,

  /// Authentication using Identity-Aware-Proxy (IAP).
  final pulumi.Input<IapCredentialWebsecurityscannerV1beta?>? iapCredential,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customAccount':
          ?pulumi.Input.mapOptionalInputValue<
            CustomAccountWebsecurityscannerV1beta,
            Map<String, dynamic>
          >(customAccount, (value) => value.toMap()),
      'googleAccount':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleAccountWebsecurityscannerV1beta,
            Map<String, dynamic>
          >(googleAccount, (value) => value.toMap()),
      'iapCredential':
          ?pulumi.Input.mapOptionalInputValue<
            IapCredentialWebsecurityscannerV1beta,
            Map<String, dynamic>
          >(iapCredential, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customAccount: pulumi.decodeOptionalObjectInput(
        map['customAccount'],
        CustomAccountWebsecurityscannerV1beta.fromMap,
      ),
      googleAccount: pulumi.decodeOptionalObjectInput(
        map['googleAccount'],
        GoogleAccountWebsecurityscannerV1beta.fromMap,
      ),
      iapCredential: pulumi.decodeOptionalObjectInput(
        map['iapCredential'],
        IapCredentialWebsecurityscannerV1beta.fromMap,
      ),
    );
  }
}
