// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_firewall_firewall_status_capacity_usage_summary_cidr.dart';

class const GetFirewallFirewallStatusCapacityUsageSummary({
  /// Capacity usage of CIDR blocks used by IP set references in a firewall.
  required final pulumi.Input<
    List<GetFirewallFirewallStatusCapacityUsageSummaryCidr>
  >
  cidrs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cidrs':
          pulumi.Input.mapInputValue<
            List<GetFirewallFirewallStatusCapacityUsageSummaryCidr>,
            List<Map<String, dynamic>>
          >(
            cidrs,
            (value) =>
                pulumi.Input.encodeList<
                  GetFirewallFirewallStatusCapacityUsageSummaryCidr,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cidrs: pulumi.decodeInput(
        map['cidrs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFirewallFirewallStatusCapacityUsageSummaryCidr.fromMap,
        ),
      ),
    );
  }
}
