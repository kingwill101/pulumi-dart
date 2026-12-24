// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'load_balancer_pool_set_fixed_response.dart';
import 'load_balancer_pool_set_match.dart';
import 'load_balancer_pool_set_overrides.dart';

class const LoadBalancerPoolSet({
  /// Disable this specific pool set. It will no longer be evaluated.
  final pulumi.Input<bool?>? disabled,

  /// A collection of fields used to directly respond to the client instead of routing to a pool. When supplied on a rule, that rule stops further rule evaluation.
  final pulumi.Input<LoadBalancerPoolSetFixedResponse?>? fixedResponse,

  /// Determines which requests a pool set applies to. Set `topology` to match by location or `default: true` to match all requests; the two are mutually exclusive. A pool set with no `match` matches all requests.
  final pulumi.Input<LoadBalancerPoolSetMatch?>? match,

  /// A human-readable name for this pool set.
  final pulumi.Input<String?>? name,

  /// The behavior a pool set applies when its `match` succeeds. A strict subset of a rule's `overrides`: a pool set replaces the topology wholesale with a flat pool list (`pools`), so only the declarative pool-routing fields plus `fallbackPool` and `steeringPolicy` are settable. All fields are optional.
  final pulumi.Input<LoadBalancerPoolSetOverrides?>? overrides,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disabled': ?disabled,
      'fixedResponse':
          ?pulumi.Input.mapOptionalInputValue<
            LoadBalancerPoolSetFixedResponse,
            Map<String, dynamic>
          >(fixedResponse, (value) => value.toMap()),
      'match':
          ?pulumi.Input.mapOptionalInputValue<
            LoadBalancerPoolSetMatch,
            Map<String, dynamic>
          >(match, (value) => value.toMap()),
      'name': ?name,
      'overrides':
          ?pulumi.Input.mapOptionalInputValue<
            LoadBalancerPoolSetOverrides,
            Map<String, dynamic>
          >(overrides, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disabled: pulumi.decodeOptionalInput(map['disabled'], pulumi.decodeBool),
      fixedResponse: pulumi.decodeOptionalObjectInput(
        map['fixedResponse'],
        LoadBalancerPoolSetFixedResponse.fromMap,
      ),
      match: pulumi.decodeOptionalObjectInput(
        map['match'],
        LoadBalancerPoolSetMatch.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      overrides: pulumi.decodeOptionalObjectInput(
        map['overrides'],
        LoadBalancerPoolSetOverrides.fromMap,
      ),
    );
  }
}
