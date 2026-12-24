// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_firewall_firewall_status_capacity_usage_summary_cidr_ip_set_reference.dart';

class const GetFirewallFirewallStatusCapacityUsageSummaryCidr({
  /// Available number of CIDR blocks available for use by the IP set references in a firewall.
  required final pulumi.Input<int> availableCidrCount,

  /// List of IP set references used by a firewall.
  required final pulumi.Input<
    List<GetFirewallFirewallStatusCapacityUsageSummaryCidrIpSetReference>
  >
  ipSetReferences,

  /// Number of CIDR blocks used by the IP set references in a firewall.
  required final pulumi.Input<int> utilizedCidrCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availableCidrCount': availableCidrCount,
      'ipSetReferences':
          pulumi.Input.mapInputValue<
            List<
              GetFirewallFirewallStatusCapacityUsageSummaryCidrIpSetReference
            >,
            List<Map<String, dynamic>>
          >(
            ipSetReferences,
            (value) =>
                pulumi.Input.encodeList<
                  GetFirewallFirewallStatusCapacityUsageSummaryCidrIpSetReference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'utilizedCidrCount': utilizedCidrCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availableCidrCount: pulumi.decodeInput(
        map['availableCidrCount'],
        pulumi.decodeInt,
      ),
      ipSetReferences: pulumi.decodeInput(
        map['ipSetReferences'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFirewallFirewallStatusCapacityUsageSummaryCidrIpSetReference
              .fromMap,
        ),
      ),
      utilizedCidrCount: pulumi.decodeInput(
        map['utilizedCidrCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
