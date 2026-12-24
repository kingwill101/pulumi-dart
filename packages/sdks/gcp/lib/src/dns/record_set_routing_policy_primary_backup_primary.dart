// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'record_set_routing_policy_primary_backup_primary_internal_load_balancer.dart';

class const RecordSetRoutingPolicyPrimaryBackupPrimary({
  /// The Internet IP addresses to be health checked.
  final pulumi.Input<List<String>?>? externalEndpoints,

  /// The list of internal load balancers to health check.
  final pulumi.Input<
    List<RecordSetRoutingPolicyPrimaryBackupPrimaryInternalLoadBalancer>?
  >?
  internalLoadBalancers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'externalEndpoints': ?externalEndpoints,
      'internalLoadBalancers':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              RecordSetRoutingPolicyPrimaryBackupPrimaryInternalLoadBalancer
            >,
            List<Map<String, dynamic>>
          >(
            internalLoadBalancers,
            (value) =>
                pulumi.Input.encodeList<
                  RecordSetRoutingPolicyPrimaryBackupPrimaryInternalLoadBalancer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      externalEndpoints: pulumi.decodeOptionalInput(
        map['externalEndpoints'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      internalLoadBalancers: pulumi.decodeOptionalInput(
        map['internalLoadBalancers'],
        (value) => pulumi.decodeObjectList(
          value,
          RecordSetRoutingPolicyPrimaryBackupPrimaryInternalLoadBalancer
              .fromMap,
        ),
      ),
    );
  }
}
