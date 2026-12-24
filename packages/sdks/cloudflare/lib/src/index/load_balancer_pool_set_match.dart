// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'load_balancer_pool_set_match_topology.dart';

class const LoadBalancerPoolSetMatch({
  /// When true, matches every request. Cannot be combined with `topology`.
  final pulumi.Input<bool?>? default_,

  /// Matches requests by location. Set any combination of `pops`, `countries`, and `regions` (at least one is required); a request matches when its value appears in any populated list (e.g. `regions: ["WNAM"]` with `countries: ["US"]` matches a request in either WNAM or the US).
  final pulumi.Input<LoadBalancerPoolSetMatchTopology?>? topology,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'default': ?default_,
      'topology':
          ?pulumi.Input.mapOptionalInputValue<
            LoadBalancerPoolSetMatchTopology,
            Map<String, dynamic>
          >(topology, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      default_: pulumi.decodeOptionalInput(map['default'], pulumi.decodeBool),
      topology: pulumi.decodeOptionalObjectInput(
        map['topology'],
        LoadBalancerPoolSetMatchTopology.fromMap,
      ),
    );
  }
}
