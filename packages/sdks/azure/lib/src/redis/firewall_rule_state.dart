// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering FirewallRule resources.
class const FirewallRuleState({
  /// The highest IP address included in the range.
  final pulumi.Input<String?>? endIp,

  /// The name of the Firewall Rule. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the Redis Cache. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? redisCacheName,

  /// The name of the resource group in which this Redis Cache exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// The lowest IP address included in the range
  final pulumi.Input<String?>? startIp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endIp': ?endIp,
      'name': ?name,
      'redisCacheName': ?redisCacheName,
      'resourceGroupName': ?resourceGroupName,
      'startIp': ?startIp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endIp: pulumi.decodeOptionalInput(map['endIp'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      redisCacheName: pulumi.decodeOptionalInput(
        map['redisCacheName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      startIp: pulumi.decodeOptionalInput(map['startIp'], pulumi.decodeString),
    );
  }
}
