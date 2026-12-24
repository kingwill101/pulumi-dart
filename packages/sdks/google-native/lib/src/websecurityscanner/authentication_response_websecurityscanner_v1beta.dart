// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_account_response_websecurityscanner_v1beta.dart';
import 'google_account_response_websecurityscanner_v1beta.dart';
import 'iap_credential_response_websecurityscanner_v1beta.dart';

/// Scan authentication configuration.
class const AuthenticationResponseWebsecurityscannerV1beta({
  /// Authentication using a custom account.
  required final pulumi.Input<CustomAccountResponseWebsecurityscannerV1beta>
  customAccount,

  /// Authentication using a Google account.
  required final pulumi.Input<GoogleAccountResponseWebsecurityscannerV1beta>
  googleAccount,

  /// Authentication using Identity-Aware-Proxy (IAP).
  required final pulumi.Input<IapCredentialResponseWebsecurityscannerV1beta>
  iapCredential,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customAccount':
          pulumi.Input.mapInputValue<
            CustomAccountResponseWebsecurityscannerV1beta,
            Map<String, dynamic>
          >(customAccount, (value) => value.toMap()),
      'googleAccount':
          pulumi.Input.mapInputValue<
            GoogleAccountResponseWebsecurityscannerV1beta,
            Map<String, dynamic>
          >(googleAccount, (value) => value.toMap()),
      'iapCredential':
          pulumi.Input.mapInputValue<
            IapCredentialResponseWebsecurityscannerV1beta,
            Map<String, dynamic>
          >(iapCredential, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customAccount: pulumi.decodeObjectInput(
        map['customAccount'],
        CustomAccountResponseWebsecurityscannerV1beta.fromMap,
      ),
      googleAccount: pulumi.decodeObjectInput(
        map['googleAccount'],
        GoogleAccountResponseWebsecurityscannerV1beta.fromMap,
      ),
      iapCredential: pulumi.decodeObjectInput(
        map['iapCredential'],
        IapCredentialResponseWebsecurityscannerV1beta.fromMap,
      ),
    );
  }
}
