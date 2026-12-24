// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_loganalytics_cluster_customer_managed_key_cluster_customer_managed_key_args_doc}
/// The set of arguments for ClusterCustomerManagedKey.
/// {@endtemplate}
/// {@macro pulumi_loganalytics_cluster_customer_managed_key_cluster_customer_managed_key_args_doc}
class const ClusterCustomerManagedKeyArgs({
  /// The ID of the Key Vault Key to use for encryption.
  required final pulumi.Input<String> keyVaultKeyId,

  /// The ID of the Log Analytics Cluster. Changing this forces a new Log Analytics Cluster Customer Managed Key to be created.
  required final pulumi.Input<String> logAnalyticsClusterId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyVaultKeyId': keyVaultKeyId,
      'logAnalyticsClusterId': logAnalyticsClusterId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyVaultKeyId: pulumi.decodeInput(
        map['keyVaultKeyId'],
        pulumi.decodeString,
      ),
      logAnalyticsClusterId: pulumi.decodeInput(
        map['logAnalyticsClusterId'],
        pulumi.decodeString,
      ),
    );
  }
}
