// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines whether a feature can be used or what values are accepted.
class const GoogleDevtoolsRemotebuildexecutionAdminV1alphaFeaturePolicyFeatureResponse({
  /// A list of acceptable values. Only effective when the policy is `RESTRICTED`.
  required final pulumi.Input<List<String>> allowedValues,

  /// The policy of the feature.
  required final pulumi.Input<String> policy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'allowedValues': allowedValues, 'policy': policy};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedValues: pulumi.decodeInput(
        map['allowedValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      policy: pulumi.decodeInput(map['policy'], pulumi.decodeString),
    );
  }
}
