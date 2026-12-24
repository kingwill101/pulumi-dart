// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering FirewallRule resources.
class const FirewallRuleState({
  /// The end IP address of the Mongo Cluster Firewall Rule.
  final pulumi.Input<String?>? endIpAddress,

  /// The ID of the Mongo Cluster. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? mongoClusterId,

  /// The name of the Mongo Cluster Firewall Rule. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The start IP address of the Mongo Cluster Firewall Rule.
  final pulumi.Input<String?>? startIpAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endIpAddress': ?endIpAddress,
      'mongoClusterId': ?mongoClusterId,
      'name': ?name,
      'startIpAddress': ?startIpAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endIpAddress: pulumi.decodeOptionalInput(
        map['endIpAddress'],
        pulumi.decodeString,
      ),
      mongoClusterId: pulumi.decodeOptionalInput(
        map['mongoClusterId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      startIpAddress: pulumi.decodeOptionalInput(
        map['startIpAddress'],
        pulumi.decodeString,
      ),
    );
  }
}
