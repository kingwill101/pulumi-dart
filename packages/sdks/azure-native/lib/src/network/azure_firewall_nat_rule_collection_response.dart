// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_firewall_nat_rcaction_response.dart';
import 'azure_firewall_nat_rule_response.dart';

/// NAT rule collection resource.
class const AzureFirewallNatRuleCollectionResponse({
  /// The action type of a NAT rule collection.
  final pulumi.Input<AzureFirewallNatRCActionResponse?>? action,

  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The name of the resource that is unique within the Azure firewall. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// Priority of the NAT rule collection resource.
  final pulumi.Input<int?>? priority,

  /// The provisioning state of the NAT rule collection resource.
  required final pulumi.Input<String> provisioningState,

  /// Collection of rules used by a NAT rule collection.
  final pulumi.Input<List<AzureFirewallNatRuleResponse>?>? rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          ?pulumi.Input.mapOptionalInputValue<
            AzureFirewallNatRCActionResponse,
            Map<String, dynamic>
          >(action, (value) => value.toMap()),
      'etag': etag,
      'id': ?id,
      'name': ?name,
      'priority': ?priority,
      'provisioningState': provisioningState,
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<AzureFirewallNatRuleResponse>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  AzureFirewallNatRuleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalObjectInput(
        map['action'],
        AzureFirewallNatRCActionResponse.fromMap,
      ),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(
          value,
          AzureFirewallNatRuleResponse.fromMap,
        ),
      ),
    );
  }
}
