// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_devtools_remotebuildexecution_admin_v1alpha_feature_policy_feature_policy.dart';

/// Defines whether a feature can be used or what values are accepted.
class const GoogleDevtoolsRemotebuildexecutionAdminV1alphaFeaturePolicyFeature({
  /// A list of acceptable values. Only effective when the policy is `RESTRICTED`.
  final pulumi.Input<List<String>?>? allowedValues,

  /// The policy of the feature.
  final pulumi.Input<
    GoogleDevtoolsRemotebuildexecutionAdminV1alphaFeaturePolicyFeaturePolicy?
  >?
  policy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedValues': ?allowedValues,
      'policy':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleDevtoolsRemotebuildexecutionAdminV1alphaFeaturePolicyFeaturePolicy,
            String
          >(policy, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedValues: pulumi.decodeOptionalInput(
        map['allowedValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      policy: pulumi.decodeEnumOptionalInput(
        map['policy'],
        GoogleDevtoolsRemotebuildexecutionAdminV1alphaFeaturePolicyFeaturePolicy
            .fromValue,
      ),
    );
  }
}
