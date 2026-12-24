// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_magic_transit_site_lan_routed_subnet_nat.dart';

class const GetMagicTransitSiteLanRoutedSubnet({
  required final pulumi.Input<GetMagicTransitSiteLanRoutedSubnetNat> nat,

  /// A valid IPv4 address.
  required final pulumi.Input<String> nextHop,

  /// A valid CIDR notation representing an IP range.
  required final pulumi.Input<String> prefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nat':
          pulumi.Input.mapInputValue<
            GetMagicTransitSiteLanRoutedSubnetNat,
            Map<String, dynamic>
          >(nat, (value) => value.toMap()),
      'nextHop': nextHop,
      'prefix': prefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nat: pulumi.decodeObjectInput(
        map['nat'],
        GetMagicTransitSiteLanRoutedSubnetNat.fromMap,
      ),
      nextHop: pulumi.decodeInput(map['nextHop'], pulumi.decodeString),
      prefix: pulumi.decodeInput(map['prefix'], pulumi.decodeString),
    );
  }
}
