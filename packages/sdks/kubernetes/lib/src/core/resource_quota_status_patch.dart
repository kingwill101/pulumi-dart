// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ResourceQuotaStatus defines the enforced hard limits and observed use.
class const ResourceQuotaStatusPatch({
  /// Hard is the set of enforced hard limits for each named resource. More info: https://kubernetes.io/docs/concepts/policy/resource-quotas/
  final pulumi.Input<Map<String, String>?>? hard,

  /// Used is the current observed total usage of the resource in the namespace.
  final pulumi.Input<Map<String, String>?>? used,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'hard': ?hard, 'used': ?used};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hard: pulumi.decodeOptionalInput(
        map['hard'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      used: pulumi.decodeOptionalInput(
        map['used'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
