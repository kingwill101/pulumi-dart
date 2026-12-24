// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_rule.dart';

/// {@template pulumi_network_network_security_group_args_doc}
/// The set of arguments for NetworkSecurityGroup.
/// {@endtemplate}
/// {@macro pulumi_network_network_security_group_args_doc}
class const NetworkSecurityGroupArgs({
  /// When enabled, flows created from Network Security Group connections will be re-evaluated when rules are updates. Initial enablement will trigger re-evaluation.
  final pulumi.Input<bool?>? flushConnection,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// The name of the network security group.
  final pulumi.Input<String?>? networkSecurityGroupName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// A collection of security rules of the network security group.
  /// These are also available as standalone resources. Do not mix inline and standalone resource as they will conflict with each other, leading to resources deletion.
  final pulumi.Input<List<SecurityRule>?>? securityRules,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'flushConnection': ?flushConnection,
      'id': ?id,
      'location': ?location,
      'networkSecurityGroupName': ?networkSecurityGroupName,
      'resourceGroupName': resourceGroupName,
      'securityRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<SecurityRule>,
            List<Map<String, dynamic>>
          >(
            securityRules,
            (value) =>
                pulumi.Input.encodeList<SecurityRule, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      flushConnection: pulumi.decodeOptionalInput(
        map['flushConnection'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      networkSecurityGroupName: pulumi.decodeOptionalInput(
        map['networkSecurityGroupName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      securityRules: pulumi.decodeOptionalInput(
        map['securityRules'],
        (value) => pulumi.decodeObjectList(value, SecurityRule.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
