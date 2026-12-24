// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_access_policies_access_policy.dart';

/// Result data returned by getAccessPolicies.
class const GetAccessPoliciesResult({
  /// List of available access policies.
  final List<GetAccessPoliciesAccessPolicy>? accessPolicies,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessPolicies': ?switch (accessPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAccessPoliciesAccessPolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessPolicies: pulumi.decodeOptional(
        map['accessPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAccessPoliciesAccessPolicy.fromMap,
        ),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
