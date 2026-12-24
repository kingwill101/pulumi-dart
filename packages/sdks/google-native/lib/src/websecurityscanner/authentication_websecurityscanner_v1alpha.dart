// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_account_websecurityscanner_v1alpha.dart';
import 'google_account_websecurityscanner_v1alpha.dart';

/// Scan authentication configuration.
class const AuthenticationWebsecurityscannerV1alpha({
  /// Authentication using a custom account.
  final pulumi.Input<CustomAccountWebsecurityscannerV1alpha?>? customAccount,

  /// Authentication using a Google account.
  final pulumi.Input<GoogleAccountWebsecurityscannerV1alpha?>? googleAccount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customAccount':
          ?pulumi.Input.mapOptionalInputValue<
            CustomAccountWebsecurityscannerV1alpha,
            Map<String, dynamic>
          >(customAccount, (value) => value.toMap()),
      'googleAccount':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleAccountWebsecurityscannerV1alpha,
            Map<String, dynamic>
          >(googleAccount, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customAccount: pulumi.decodeOptionalObjectInput(
        map['customAccount'],
        CustomAccountWebsecurityscannerV1alpha.fromMap,
      ),
      googleAccount: pulumi.decodeOptionalObjectInput(
        map['googleAccount'],
        GoogleAccountWebsecurityscannerV1alpha.fromMap,
      ),
    );
  }
}
