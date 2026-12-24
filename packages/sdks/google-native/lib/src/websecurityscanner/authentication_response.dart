// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_account_response.dart';
import 'google_account_response.dart';
import 'iap_credential_response.dart';

/// Scan authentication configuration.
class const AuthenticationResponse({
  /// Authentication using a custom account.
  required final pulumi.Input<CustomAccountResponse> customAccount,

  /// Authentication using a Google account.
  required final pulumi.Input<GoogleAccountResponse> googleAccount,

  /// Authentication using Identity-Aware-Proxy (IAP).
  required final pulumi.Input<IapCredentialResponse> iapCredential,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customAccount':
          pulumi.Input.mapInputValue<
            CustomAccountResponse,
            Map<String, dynamic>
          >(customAccount, (value) => value.toMap()),
      'googleAccount':
          pulumi.Input.mapInputValue<
            GoogleAccountResponse,
            Map<String, dynamic>
          >(googleAccount, (value) => value.toMap()),
      'iapCredential':
          pulumi.Input.mapInputValue<
            IapCredentialResponse,
            Map<String, dynamic>
          >(iapCredential, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customAccount: pulumi.decodeObjectInput(
        map['customAccount'],
        CustomAccountResponse.fromMap,
      ),
      googleAccount: pulumi.decodeObjectInput(
        map['googleAccount'],
        GoogleAccountResponse.fromMap,
      ),
      iapCredential: pulumi.decodeObjectInput(
        map['iapCredential'],
        IapCredentialResponse.fromMap,
      ),
    );
  }
}
