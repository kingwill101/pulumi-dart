// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'iap_test_service_account_info_websecurityscanner_v1beta.dart';

/// Describes authentication configuration for Identity-Aware-Proxy (IAP).
class const IapCredentialWebsecurityscannerV1beta({
  /// Authentication configuration when Web-Security-Scanner service account is added in Identity-Aware-Proxy (IAP) access policies.
  final pulumi.Input<IapTestServiceAccountInfoWebsecurityscannerV1beta?>?
  iapTestServiceAccountInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'iapTestServiceAccountInfo':
          ?pulumi.Input.mapOptionalInputValue<
            IapTestServiceAccountInfoWebsecurityscannerV1beta,
            Map<String, dynamic>
          >(iapTestServiceAccountInfo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      iapTestServiceAccountInfo: pulumi.decodeOptionalObjectInput(
        map['iapTestServiceAccountInfo'],
        IapTestServiceAccountInfoWebsecurityscannerV1beta.fromMap,
      ),
    );
  }
}
