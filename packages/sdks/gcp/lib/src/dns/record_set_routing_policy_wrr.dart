// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'record_set_routing_policy_wrr_health_checked_targets.dart';

class const RecordSetRoutingPolicyWrr({
  /// The list of targets to be health checked. Note that if DNSSEC is enabled for this zone, only one of `rrdatas` or `healthCheckedTargets` can be set.
  /// Structure is documented below.
  final pulumi.Input<RecordSetRoutingPolicyWrrHealthCheckedTargets?>?
  healthCheckedTargets,

  /// Same as `rrdatas` above.
  final pulumi.Input<List<String>?>? rrdatas,

  /// The ratio of traffic routed to the target.
  required final pulumi.Input<double> weight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'healthCheckedTargets':
          ?pulumi.Input.mapOptionalInputValue<
            RecordSetRoutingPolicyWrrHealthCheckedTargets,
            Map<String, dynamic>
          >(healthCheckedTargets, (value) => value.toMap()),
      'rrdatas': ?rrdatas,
      'weight': weight,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      healthCheckedTargets: pulumi.decodeOptionalObjectInput(
        map['healthCheckedTargets'],
        RecordSetRoutingPolicyWrrHealthCheckedTargets.fromMap,
      ),
      rrdatas: pulumi.decodeOptionalInput(
        map['rrdatas'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      weight: pulumi.decodeInput(map['weight'], pulumi.decodeNumber),
    );
  }
}
