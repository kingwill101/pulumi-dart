// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ClusterCustomerManagedKey resources.
class const ClusterCustomerManagedKeyState({
  /// The ID of the Key Vault Key to use for encryption.
  final pulumi.Input<String?>? keyVaultKeyId,

  /// The ID of the Log Analytics Cluster. Changing this forces a new Log Analytics Cluster Customer Managed Key to be created.
  final pulumi.Input<String?>? logAnalyticsClusterId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyVaultKeyId': ?keyVaultKeyId,
      'logAnalyticsClusterId': ?logAnalyticsClusterId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyVaultKeyId: pulumi.decodeOptionalInput(
        map['keyVaultKeyId'],
        pulumi.decodeString,
      ),
      logAnalyticsClusterId: pulumi.decodeOptionalInput(
        map['logAnalyticsClusterId'],
        pulumi.decodeString,
      ),
    );
  }
}
