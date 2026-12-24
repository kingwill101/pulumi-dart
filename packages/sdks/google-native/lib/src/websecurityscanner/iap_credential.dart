// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'iap_test_service_account_info.dart';

/// Describes authentication configuration for Identity-Aware-Proxy (IAP).
class const IapCredential({
  /// Authentication configuration when Web-Security-Scanner service account is added in Identity-Aware-Proxy (IAP) access policies.
  final pulumi.Input<IapTestServiceAccountInfo?>? iapTestServiceAccountInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'iapTestServiceAccountInfo':
          ?pulumi.Input.mapOptionalInputValue<
            IapTestServiceAccountInfo,
            Map<String, dynamic>
          >(iapTestServiceAccountInfo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      iapTestServiceAccountInfo: pulumi.decodeOptionalObjectInput(
        map['iapTestServiceAccountInfo'],
        IapTestServiceAccountInfo.fromMap,
      ),
    );
  }
}
