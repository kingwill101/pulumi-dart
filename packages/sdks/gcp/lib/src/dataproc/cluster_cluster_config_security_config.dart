// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_cluster_config_security_config_identity_config.dart';
import 'cluster_cluster_config_security_config_kerberos_config.dart';

class const ClusterClusterConfigSecurityConfig({
  /// Identity Configuration. At least one of `identityConfig`
  /// or `kerberosConfig` is required.
  final pulumi.Input<ClusterClusterConfigSecurityConfigIdentityConfig?>?
  identityConfig,

  /// Kerberos Configuration. At least one of `identityConfig`
  /// or `kerberosConfig` is required.
  final pulumi.Input<ClusterClusterConfigSecurityConfigKerberosConfig?>?
  kerberosConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identityConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterClusterConfigSecurityConfigIdentityConfig,
            Map<String, dynamic>
          >(identityConfig, (value) => value.toMap()),
      'kerberosConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterClusterConfigSecurityConfigKerberosConfig,
            Map<String, dynamic>
          >(kerberosConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identityConfig: pulumi.decodeOptionalObjectInput(
        map['identityConfig'],
        ClusterClusterConfigSecurityConfigIdentityConfig.fromMap,
      ),
      kerberosConfig: pulumi.decodeOptionalObjectInput(
        map['kerberosConfig'],
        ClusterClusterConfigSecurityConfigKerberosConfig.fromMap,
      ),
    );
  }
}
