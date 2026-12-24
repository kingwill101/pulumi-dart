// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustCwsWorkloadFindOneBy({
  /// Sort direction (default: asc)
  /// Available values: "asc", "desc".
  required final pulumi.Input<String> direction,

  /// Filter by workload name (case-insensitive substring match)
  final pulumi.Input<String?>? name,

  /// Field to order results by (default: created*at)
  /// Available values: "name", "created*at", "updatedAt".
  required final pulumi.Input<String> order,

  /// Filter to workloads attached to this policy set
  final pulumi.Input<String?>? policySetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'direction': direction,
      'name': ?name,
      'order': order,
      'policySetId': ?policySetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      direction: pulumi.decodeInput(map['direction'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      order: pulumi.decodeInput(map['order'], pulumi.decodeString),
      policySetId: pulumi.decodeOptionalInput(
        map['policySetId'],
        pulumi.decodeString,
      ),
    );
  }
}
