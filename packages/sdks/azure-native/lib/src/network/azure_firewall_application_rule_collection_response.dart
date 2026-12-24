// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_firewall_application_rule_response.dart';
import 'azure_firewall_rcaction_response.dart';

/// Application rule collection resource.
class const AzureFirewallApplicationRuleCollectionResponse({
  /// The action type of a rule collection.
  final pulumi.Input<AzureFirewallRCActionResponse?>? action,

  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The name of the resource that is unique within the Azure firewall. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// Priority of the application rule collection resource.
  final pulumi.Input<int?>? priority,

  /// The provisioning state of the application rule collection resource.
  required final pulumi.Input<String> provisioningState,

  /// Collection of rules used by a application rule collection.
  final pulumi.Input<List<AzureFirewallApplicationRuleResponse>?>? rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          ?pulumi.Input.mapOptionalInputValue<
            AzureFirewallRCActionResponse,
            Map<String, dynamic>
          >(action, (value) => value.toMap()),
      'etag': etag,
      'id': ?id,
      'name': ?name,
      'priority': ?priority,
      'provisioningState': provisioningState,
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<AzureFirewallApplicationRuleResponse>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  AzureFirewallApplicationRuleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalObjectInput(
        map['action'],
        AzureFirewallRCActionResponse.fromMap,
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
          AzureFirewallApplicationRuleResponse.fromMap,
        ),
      ),
    );
  }
}
