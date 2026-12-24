// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The StorageQoSPolicy definition.
class const StorageQoSPolicyResponse({
  /// The Bandwidth Limit for internet traffic.
  final pulumi.Input<double?>? bandwidthLimit,

  /// The ID of the QoS policy.
  final pulumi.Input<String?>? id,

  /// The maximum IO operations per second.
  final pulumi.Input<double?>? iopsMaximum,

  /// The minimum IO operations per second.
  final pulumi.Input<double?>? iopsMinimum,

  /// The name of the policy.
  final pulumi.Input<String?>? name,

  /// The underlying policy.
  final pulumi.Input<String?>? policyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bandwidthLimit': ?bandwidthLimit,
      'id': ?id,
      'iopsMaximum': ?iopsMaximum,
      'iopsMinimum': ?iopsMinimum,
      'name': ?name,
      'policyId': ?policyId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bandwidthLimit: pulumi.decodeOptionalInput(
        map['bandwidthLimit'],
        pulumi.decodeNumber,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      iopsMaximum: pulumi.decodeOptionalInput(
        map['iopsMaximum'],
        pulumi.decodeNumber,
      ),
      iopsMinimum: pulumi.decodeOptionalInput(
        map['iopsMinimum'],
        pulumi.decodeNumber,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      policyId: pulumi.decodeOptionalInput(
        map['policyId'],
        pulumi.decodeString,
      ),
    );
  }
}
