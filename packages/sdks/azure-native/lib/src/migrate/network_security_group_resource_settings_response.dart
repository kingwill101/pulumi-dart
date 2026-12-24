// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'nsg_security_rule_response.dart';

/// Defines the NSG resource settings.
class const NetworkSecurityGroupResourceSettingsResponse({
  /// The resource type. For example, the value can be Microsoft.Compute/virtualMachines.
  /// Expected value is 'Microsoft.Network/networkSecurityGroups'.
  required final pulumi.Input<String> resourceType,

  /// Gets or sets Security rules of network security group.
  final pulumi.Input<List<NsgSecurityRuleResponse>?>? securityRules,

  /// Gets or sets the Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Gets or sets the target resource group name.
  final pulumi.Input<String?>? targetResourceGroupName,

  /// Gets or sets the target Resource name.
  final pulumi.Input<String?>? targetResourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceType': resourceType,
      'securityRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<NsgSecurityRuleResponse>,
            List<Map<String, dynamic>>
          >(
            securityRules,
            (value) =>
                pulumi.Input.encodeList<
                  NsgSecurityRuleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': ?tags,
      'targetResourceGroupName': ?targetResourceGroupName,
      'targetResourceName': ?targetResourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceType: pulumi.decodeInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
      securityRules: pulumi.decodeOptionalInput(
        map['securityRules'],
        (value) =>
            pulumi.decodeObjectList(value, NsgSecurityRuleResponse.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetResourceGroupName: pulumi.decodeOptionalInput(
        map['targetResourceGroupName'],
        pulumi.decodeString,
      ),
      targetResourceName: pulumi.decodeOptionalInput(
        map['targetResourceName'],
        pulumi.decodeString,
      ),
    );
  }
}
