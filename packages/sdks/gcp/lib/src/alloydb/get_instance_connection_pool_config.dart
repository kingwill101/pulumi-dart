// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetInstanceConnectionPoolConfig({
  /// Whether to enabled Managed Connection Pool.
  required final pulumi.Input<bool> enabled,

  /// Flags for configuring managed connection pooling when it is enabled.
  /// These flags will only be set if 'connection_pool_config.enabled' is
  /// true.
  /// Please see
  /// https://cloud.google.com/alloydb/docs/configure-managed-connection-pooling#configuration-options
  /// for a comprehensive list of flags that can be set. To specify the flags
  /// in Terraform, please remove the "connection-pooling-" prefix and use
  /// underscores instead of dashes in the name. For example,
  /// "connection-pooling-pool-mode" would be "poolMode".
  required final pulumi.Input<Map<String, String>> flags,

  /// The number of running poolers per instance.
  required final pulumi.Input<int> poolerCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'flags': flags,
      'poolerCount': poolerCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      flags: pulumi.decodeInput(
        map['flags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      poolerCount: pulumi.decodeInput(map['poolerCount'], pulumi.decodeInt),
    );
  }
}
