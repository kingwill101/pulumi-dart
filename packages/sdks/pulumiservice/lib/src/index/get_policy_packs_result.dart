// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_pack_summary.dart';

/// Result data returned by getPolicyPacks.
class const GetPolicyPacksResult({
  /// List of policy packs in the organization.
  final List<PolicyPackSummary>? policyPacks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policyPacks': ?switch (policyPacks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<PolicyPackSummary, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policyPacks: pulumi.decodeOptional(
        map['policyPacks'],
        (value) => pulumi.decodeObjectList(value, PolicyPackSummary.fromMap),
      ),
    );
  }
}
