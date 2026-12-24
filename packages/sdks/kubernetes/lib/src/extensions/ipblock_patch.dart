// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// DEPRECATED 1.9 - This group version of IPBlock is deprecated by networking/v1/IPBlock. IPBlock describes a particular CIDR (Ex. "192.168.1.1/24") that is allowed to the pods matched by a NetworkPolicySpec's podSelector. The except entry describes CIDRs that should not be included within this rule.
class const IPBlockPatch({
  /// CIDR is a string representing the IP Block Valid examples are "192.168.1.1/24"
  final pulumi.Input<String?>? cidr,

  /// Except is a slice of CIDRs that should not be included within an IP Block Valid examples are "192.168.1.1/24" Except values will be rejected if they are outside the CIDR range
  final pulumi.Input<List<String>?>? except,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cidr': ?cidr, 'except': ?except};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cidr: pulumi.decodeOptionalInput(map['cidr'], pulumi.decodeString),
      except: pulumi.decodeOptionalInput(
        map['except'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
