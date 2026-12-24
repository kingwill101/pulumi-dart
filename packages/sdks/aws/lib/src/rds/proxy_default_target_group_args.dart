// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'proxy_default_target_group_connection_pool_config.dart';

/// {@template pulumi_rds_proxy_default_target_group_proxy_default_target_group_args_doc}
/// The set of arguments for ProxyDefaultTargetGroup.
/// {@endtemplate}
/// {@macro pulumi_rds_proxy_default_target_group_proxy_default_target_group_args_doc}
class const ProxyDefaultTargetGroupArgs({
  /// Settings that determine the size and behavior of the connection pool for the target group. See `connectionPoolConfig` Block for details.
  final pulumi.Input<ProxyDefaultTargetGroupConnectionPoolConfig?>?
  connectionPoolConfig,

  /// Name of the RDS DB Proxy.
  required final pulumi.Input<String> dbProxyName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionPoolConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ProxyDefaultTargetGroupConnectionPoolConfig,
            Map<String, dynamic>
          >(connectionPoolConfig, (value) => value.toMap()),
      'dbProxyName': dbProxyName,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionPoolConfig: pulumi.decodeOptionalObjectInput(
        map['connectionPoolConfig'],
        ProxyDefaultTargetGroupConnectionPoolConfig.fromMap,
      ),
      dbProxyName: pulumi.decodeInput(map['dbProxyName'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
