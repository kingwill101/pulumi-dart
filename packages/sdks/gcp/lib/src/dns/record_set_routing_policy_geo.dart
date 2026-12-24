// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'record_set_routing_policy_geo_health_checked_targets.dart';

class const RecordSetRoutingPolicyGeo({
  /// For A and AAAA types only. The list of targets to be health checked. These can be specified along with `rrdatas` within this item.
  /// Structure is documented below.
  final pulumi.Input<RecordSetRoutingPolicyGeoHealthCheckedTargets?>?
  healthCheckedTargets,

  /// The location name defined in Google Cloud.
  required final pulumi.Input<String> location,

  /// Same as `rrdatas` above.
  final pulumi.Input<List<String>?>? rrdatas,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'healthCheckedTargets':
          ?pulumi.Input.mapOptionalInputValue<
            RecordSetRoutingPolicyGeoHealthCheckedTargets,
            Map<String, dynamic>
          >(healthCheckedTargets, (value) => value.toMap()),
      'location': location,
      'rrdatas': ?rrdatas,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      healthCheckedTargets: pulumi.decodeOptionalObjectInput(
        map['healthCheckedTargets'],
        RecordSetRoutingPolicyGeoHealthCheckedTargets.fromMap,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      rrdatas: pulumi.decodeOptionalInput(
        map['rrdatas'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
