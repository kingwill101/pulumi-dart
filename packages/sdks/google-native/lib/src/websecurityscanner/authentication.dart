// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_account.dart';
import 'google_account.dart';
import 'iap_credential.dart';

/// Scan authentication configuration.
class const Authentication({
  /// Authentication using a custom account.
  final pulumi.Input<CustomAccount?>? customAccount,

  /// Authentication using a Google account.
  final pulumi.Input<GoogleAccount?>? googleAccount,

  /// Authentication using Identity-Aware-Proxy (IAP).
  final pulumi.Input<IapCredential?>? iapCredential,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customAccount':
          ?pulumi.Input.mapOptionalInputValue<
            CustomAccount,
            Map<String, dynamic>
          >(customAccount, (value) => value.toMap()),
      'googleAccount':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleAccount,
            Map<String, dynamic>
          >(googleAccount, (value) => value.toMap()),
      'iapCredential':
          ?pulumi.Input.mapOptionalInputValue<
            IapCredential,
            Map<String, dynamic>
          >(iapCredential, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customAccount: pulumi.decodeOptionalObjectInput(
        map['customAccount'],
        CustomAccount.fromMap,
      ),
      googleAccount: pulumi.decodeOptionalObjectInput(
        map['googleAccount'],
        GoogleAccount.fromMap,
      ),
      iapCredential: pulumi.decodeOptionalObjectInput(
        map['iapCredential'],
        IapCredential.fromMap,
      ),
    );
  }
}
