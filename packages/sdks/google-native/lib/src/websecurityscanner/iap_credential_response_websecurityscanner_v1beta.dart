// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'iap_test_service_account_info_response_websecurityscanner_v1beta.dart';

/// Describes authentication configuration for Identity-Aware-Proxy (IAP).
class const IapCredentialResponseWebsecurityscannerV1beta({
  /// Authentication configuration when Web-Security-Scanner service account is added in Identity-Aware-Proxy (IAP) access policies.
  required final pulumi.Input<
    IapTestServiceAccountInfoResponseWebsecurityscannerV1beta
  >
  iapTestServiceAccountInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'iapTestServiceAccountInfo':
          pulumi.Input.mapInputValue<
            IapTestServiceAccountInfoResponseWebsecurityscannerV1beta,
            Map<String, dynamic>
          >(iapTestServiceAccountInfo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      iapTestServiceAccountInfo: pulumi.decodeObjectInput(
        map['iapTestServiceAccountInfo'],
        IapTestServiceAccountInfoResponseWebsecurityscannerV1beta.fromMap,
      ),
    );
  }
}
