// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_account_response_websecurityscanner_v1alpha.dart';
import 'google_account_response_websecurityscanner_v1alpha.dart';

/// Scan authentication configuration.
class const AuthenticationResponseWebsecurityscannerV1alpha({
  /// Authentication using a custom account.
  required final pulumi.Input<CustomAccountResponseWebsecurityscannerV1alpha>
  customAccount,

  /// Authentication using a Google account.
  required final pulumi.Input<GoogleAccountResponseWebsecurityscannerV1alpha>
  googleAccount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customAccount':
          pulumi.Input.mapInputValue<
            CustomAccountResponseWebsecurityscannerV1alpha,
            Map<String, dynamic>
          >(customAccount, (value) => value.toMap()),
      'googleAccount':
          pulumi.Input.mapInputValue<
            GoogleAccountResponseWebsecurityscannerV1alpha,
            Map<String, dynamic>
          >(googleAccount, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customAccount: pulumi.decodeObjectInput(
        map['customAccount'],
        CustomAccountResponseWebsecurityscannerV1alpha.fromMap,
      ),
      googleAccount: pulumi.decodeObjectInput(
        map['googleAccount'],
        GoogleAccountResponseWebsecurityscannerV1alpha.fromMap,
      ),
    );
  }
}
