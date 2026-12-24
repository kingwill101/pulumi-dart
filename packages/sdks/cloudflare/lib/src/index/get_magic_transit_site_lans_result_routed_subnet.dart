// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_magic_transit_site_lans_result_routed_subnet_nat.dart';

class const GetMagicTransitSiteLansResultRoutedSubnet({
  required final pulumi.Input<GetMagicTransitSiteLansResultRoutedSubnetNat> nat,

  /// A valid IPv4 address.
  required final pulumi.Input<String> nextHop,

  /// A valid CIDR notation representing an IP range.
  required final pulumi.Input<String> prefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nat':
          pulumi.Input.mapInputValue<
            GetMagicTransitSiteLansResultRoutedSubnetNat,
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
        GetMagicTransitSiteLansResultRoutedSubnetNat.fromMap,
      ),
      nextHop: pulumi.decodeInput(map['nextHop'], pulumi.decodeString),
      prefix: pulumi.decodeInput(map['prefix'], pulumi.decodeString),
    );
  }
}
