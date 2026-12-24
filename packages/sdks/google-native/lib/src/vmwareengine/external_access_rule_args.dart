// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'external_access_rule_action.dart';
import 'ip_range.dart';

/// {@template pulumi_vmwareengine_v1_external_access_rule_args_doc}
/// The set of arguments for ExternalAccessRule.
/// {@endtemplate}
/// {@macro pulumi_vmwareengine_v1_external_access_rule_args_doc}
class const ExternalAccessRuleArgs({
  /// The action that the external access rule performs.
  final pulumi.Input<ExternalAccessRuleAction?>? action,

  /// User-provided description for this external access rule.
  final pulumi.Input<String?>? description,

  /// If destination ranges are specified, the external access rule applies only to the traffic that has a destination IP address in these ranges. The specified IP addresses must have reserved external IP addresses in the scope of the parent network policy. To match all external IP addresses in the scope of the parent network policy, specify `0.0.0.0/0`. To match a specific external IP address, specify it using the `IpRange.external_address` property.
  final pulumi.Input<List<IpRange>?>? destinationIpRanges,

  /// A list of destination ports to which the external access rule applies. This field is only applicable for the UDP or TCP protocol. Each entry must be either an integer or a range. For example: `["22"]`, `["80","443"]`, or `["12345-12349"]`. To match all destination ports, specify `["0-65535"]`.
  final pulumi.Input<List<String>?>? destinationPorts,

  /// Required. The user-provided identifier of the `ExternalAccessRule` to be created. This identifier must be unique among `ExternalAccessRule` resources within the parent and becomes the final token in the name URI. The identifier must meet the following requirements: * Only contains 1-63 alphanumeric characters and hyphens * Begins with an alphabetical character * Ends with a non-hyphen character * Not formatted as a UUID * Complies with [RFC 1034](https://datatracker.ietf.org/doc/html/rfc1034) (section 3.5)
  required final pulumi.Input<String> externalAccessRuleId,

  /// The IP protocol to which the external access rule applies. This value can be one of the following three protocol strings (not case-sensitive): `tcp`, `udp`, or `icmp`.
  final pulumi.Input<String?>? ipProtocol,
  final pulumi.Input<String?>? location,
  required final pulumi.Input<String> networkPolicyId,

  /// External access rule priority, which determines the external access rule to use when multiple rules apply. If multiple rules have the same priority, their ordering is non-deterministic. If specific ordering is required, assign unique priorities to enforce such ordering. The external access rule priority is an integer from 100 to 4096, both inclusive. Lower integers indicate higher precedence. For example, a rule with priority `100` has higher precedence than a rule with priority `101`.
  final pulumi.Input<int?>? priority,
  final pulumi.Input<String?>? project,

  /// A request ID to identify requests. Specify a unique request ID so that if you must retry your request, the server will know to ignore the request if it has already been completed. The server guarantees that a request doesn't result in creation of duplicate commitments for at least 60 minutes. For example, consider a situation where you make an initial request and the request times out. If you make the request again with the same request ID, the server can check if the original operation with the same request ID was received, and if so, will ignore the second request. This prevents clients from accidentally creating duplicate commitments. The request ID must be a valid UUID with the exception that zero UUID is not supported (00000000-0000-0000-0000-000000000000).
  final pulumi.Input<String?>? requestId,

  /// If source ranges are specified, the external access rule applies only to traffic that has a source IP address in these ranges. These ranges can either be expressed in the CIDR format or as an IP address. As only inbound rules are supported, `ExternalAddress` resources cannot be the source IP addresses of an external access rule. To match all source addresses, specify `0.0.0.0/0`.
  final pulumi.Input<List<IpRange>?>? sourceIpRanges,

  /// A list of source ports to which the external access rule applies. This field is only applicable for the UDP or TCP protocol. Each entry must be either an integer or a range. For example: `["22"]`, `["80","443"]`, or `["12345-12349"]`. To match all source ports, specify `["0-65535"]`.
  final pulumi.Input<List<String>?>? sourcePorts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          ?pulumi.Input.mapOptionalInputValue<ExternalAccessRuleAction, String>(
            action,
            (value) => value.wireValue,
          ),
      'description': ?description,
      'destinationIpRanges':
          ?pulumi.Input.mapOptionalInputValue<
            List<IpRange>,
            List<Map<String, dynamic>>
          >(
            destinationIpRanges,
            (value) => pulumi.Input.encodeList<IpRange, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'destinationPorts': ?destinationPorts,
      'externalAccessRuleId': externalAccessRuleId,
      'ipProtocol': ?ipProtocol,
      'location': ?location,
      'networkPolicyId': networkPolicyId,
      'priority': ?priority,
      'project': ?project,
      'requestId': ?requestId,
      'sourceIpRanges':
          ?pulumi.Input.mapOptionalInputValue<
            List<IpRange>,
            List<Map<String, dynamic>>
          >(
            sourceIpRanges,
            (value) => pulumi.Input.encodeList<IpRange, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'sourcePorts': ?sourcePorts,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeEnumOptionalInput(
        map['action'],
        ExternalAccessRuleAction.fromValue,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      destinationIpRanges: pulumi.decodeOptionalInput(
        map['destinationIpRanges'],
        (value) => pulumi.decodeObjectList(value, IpRange.fromMap),
      ),
      destinationPorts: pulumi.decodeOptionalInput(
        map['destinationPorts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      externalAccessRuleId: pulumi.decodeInput(
        map['externalAccessRuleId'],
        pulumi.decodeString,
      ),
      ipProtocol: pulumi.decodeOptionalInput(
        map['ipProtocol'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      networkPolicyId: pulumi.decodeInput(
        map['networkPolicyId'],
        pulumi.decodeString,
      ),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
      sourceIpRanges: pulumi.decodeOptionalInput(
        map['sourceIpRanges'],
        (value) => pulumi.decodeObjectList(value, IpRange.fromMap),
      ),
      sourcePorts: pulumi.decodeOptionalInput(
        map['sourcePorts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
