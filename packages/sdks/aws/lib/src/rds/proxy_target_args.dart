// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_rds_proxy_target_proxy_target_args_doc}
/// The set of arguments for ProxyTarget.
/// {@endtemplate}
/// {@macro pulumi_rds_proxy_target_proxy_target_args_doc}
class const ProxyTargetArgs({
  /// DB cluster identifier.
  final pulumi.Input<String?>? dbClusterIdentifier,

  /// DB instance identifier.
  final pulumi.Input<String?>? dbInstanceIdentifier,

  /// Name of the DB proxy.
  required final pulumi.Input<String> dbProxyName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Name of the target group.
  required final pulumi.Input<String> targetGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dbClusterIdentifier': ?dbClusterIdentifier,
      'dbInstanceIdentifier': ?dbInstanceIdentifier,
      'dbProxyName': dbProxyName,
      'region': ?region,
      'targetGroupName': targetGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dbClusterIdentifier: pulumi.decodeOptionalInput(
        map['dbClusterIdentifier'],
        pulumi.decodeString,
      ),
      dbInstanceIdentifier: pulumi.decodeOptionalInput(
        map['dbInstanceIdentifier'],
        pulumi.decodeString,
      ),
      dbProxyName: pulumi.decodeInput(map['dbProxyName'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      targetGroupName: pulumi.decodeInput(
        map['targetGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
