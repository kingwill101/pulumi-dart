// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'proxy_default_target_group_connection_pool_config.dart';

/// Input properties used for looking up and filtering ProxyDefaultTargetGroup resources.
class const ProxyDefaultTargetGroupState({
  /// ARN representing the target group.
  final pulumi.Input<String?>? arn,

  /// Settings that determine the size and behavior of the connection pool for the target group. See `connectionPoolConfig` Block for details.
  final pulumi.Input<ProxyDefaultTargetGroupConnectionPoolConfig?>?
  connectionPoolConfig,

  /// Name of the RDS DB Proxy.
  final pulumi.Input<String?>? dbProxyName,

  /// Name of the default target group.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'connectionPoolConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ProxyDefaultTargetGroupConnectionPoolConfig,
            Map<String, dynamic>
          >(connectionPoolConfig, (value) => value.toMap()),
      'dbProxyName': ?dbProxyName,
      'name': ?name,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      connectionPoolConfig: pulumi.decodeOptionalObjectInput(
        map['connectionPoolConfig'],
        ProxyDefaultTargetGroupConnectionPoolConfig.fromMap,
      ),
      dbProxyName: pulumi.decodeOptionalInput(
        map['dbProxyName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
