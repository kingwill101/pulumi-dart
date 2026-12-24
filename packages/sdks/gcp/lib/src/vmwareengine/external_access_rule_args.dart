// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'external_access_rule_destination_ip_range.dart';
import 'external_access_rule_source_ip_range.dart';

/// {@template pulumi_vmwareengine_external_access_rule_external_access_rule_args_doc}
/// The set of arguments for ExternalAccessRule.
/// {@endtemplate}
/// {@macro pulumi_vmwareengine_external_access_rule_external_access_rule_args_doc}
class const ExternalAccessRuleArgs({
  /// The action that the external access rule performs.
  /// Possible values are: `ALLOW`, `DENY`.
  required final pulumi.Input<String> action,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// User-provided description for the external access rule.
  final pulumi.Input<String?>? description,

  /// If destination ranges are specified, the external access rule applies only to
  /// traffic that has a destination IP address in these ranges.
  /// Structure is documented below.
  required final pulumi.Input<List<ExternalAccessRuleDestinationIpRange>>
  destinationIpRanges,

  /// A list of destination ports to which the external access rule applies.
  required final pulumi.Input<List<String>> destinationPorts,

  /// The IP protocol to which the external access rule applies.
  required final pulumi.Input<String> ipProtocol,

  /// The ID of the external access rule.
  final pulumi.Input<String?>? name,

  /// The resource name of the network policy.
  /// Resource names are schemeless URIs that follow the conventions in https://cloud.google.com/apis/design/resource_names.
  /// For example: projects/my-project/locations/us-west1-a/networkPolicies/my-policy
  required final pulumi.Input<String> parent,

  /// External access rule priority, which determines the external access rule to use when multiple rules apply.
  required final pulumi.Input<int> priority,

  /// If source ranges are specified, the external access rule applies only to
  /// traffic that has a source IP address in these ranges.
  /// Structure is documented below.
  required final pulumi.Input<List<ExternalAccessRuleSourceIpRange>>
  sourceIpRanges,

  /// A list of source ports to which the external access rule applies.
  required final pulumi.Input<List<String>> sourcePorts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'destinationIpRanges':
          pulumi.Input.mapInputValue<
            List<ExternalAccessRuleDestinationIpRange>,
            List<Map<String, dynamic>>
          >(
            destinationIpRanges,
            (value) =>
                pulumi.Input.encodeList<
                  ExternalAccessRuleDestinationIpRange,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'destinationPorts': destinationPorts,
      'ipProtocol': ipProtocol,
      'name': ?name,
      'parent': parent,
      'priority': priority,
      'sourceIpRanges':
          pulumi.Input.mapInputValue<
            List<ExternalAccessRuleSourceIpRange>,
            List<Map<String, dynamic>>
          >(
            sourceIpRanges,
            (value) =>
                pulumi.Input.encodeList<
                  ExternalAccessRuleSourceIpRange,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sourcePorts': sourcePorts,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      destinationIpRanges: pulumi.decodeInput(
        map['destinationIpRanges'],
        (value) => pulumi.decodeObjectList(
          value,
          ExternalAccessRuleDestinationIpRange.fromMap,
        ),
      ),
      destinationPorts: pulumi.decodeInput(
        map['destinationPorts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipProtocol: pulumi.decodeInput(map['ipProtocol'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parent: pulumi.decodeInput(map['parent'], pulumi.decodeString),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      sourceIpRanges: pulumi.decodeInput(
        map['sourceIpRanges'],
        (value) => pulumi.decodeObjectList(
          value,
          ExternalAccessRuleSourceIpRange.fromMap,
        ),
      ),
      sourcePorts: pulumi.decodeInput(
        map['sourcePorts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
