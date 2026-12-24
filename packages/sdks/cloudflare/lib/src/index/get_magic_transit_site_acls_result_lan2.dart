// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetMagicTransitSiteAclsResultLan2({
  /// The identifier for the LAN you want to create an ACL policy with.
  required final pulumi.Input<String> lanId,

  /// The name of the LAN based on the provided lan_id.
  required final pulumi.Input<String> lanName,

  /// Array of port ranges on the provided LAN that will be included in the ACL. If no ports or port rangess are provided, communication on any port on this LAN is allowed.
  required final pulumi.Input<List<String>> portRanges,

  /// Array of ports on the provided LAN that will be included in the ACL. If no ports or port ranges are provided, communication on any port on this LAN is allowed.
  required final pulumi.Input<List<int>> ports,

  /// Array of subnet IPs within the LAN that will be included in the ACL. If no subnets are provided, communication on any subnets on this LAN are allowed.
  required final pulumi.Input<List<String>> subnets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lanId': lanId,
      'lanName': lanName,
      'portRanges': portRanges,
      'ports': ports,
      'subnets': subnets,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lanId: pulumi.decodeInput(map['lanId'], pulumi.decodeString),
      lanName: pulumi.decodeInput(map['lanName'], pulumi.decodeString),
      portRanges: pulumi.decodeInput(
        map['portRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ports: pulumi.decodeInput(
        map['ports'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      subnets: pulumi.decodeInput(
        map['subnets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
