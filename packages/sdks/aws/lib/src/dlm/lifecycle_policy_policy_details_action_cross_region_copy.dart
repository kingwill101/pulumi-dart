// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'lifecycle_policy_policy_details_action_cross_region_copy_encryption_configuration.dart';
import 'lifecycle_policy_policy_details_action_cross_region_copy_retain_rule.dart';

class const LifecyclePolicyPolicyDetailsActionCrossRegionCopy({
  /// The encryption settings for the copied snapshot. See the `encryptionConfiguration` block. Max of 1 per action.
  required final pulumi.Input<
    LifecyclePolicyPolicyDetailsActionCrossRegionCopyEncryptionConfiguration
  >
  encryptionConfiguration,
  final pulumi.Input<
    LifecyclePolicyPolicyDetailsActionCrossRegionCopyRetainRule?
  >?
  retainRule,
  required final pulumi.Input<String> target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptionConfiguration':
          pulumi.Input.mapInputValue<
            LifecyclePolicyPolicyDetailsActionCrossRegionCopyEncryptionConfiguration,
            Map<String, dynamic>
          >(encryptionConfiguration, (value) => value.toMap()),
      'retainRule':
          ?pulumi.Input.mapOptionalInputValue<
            LifecyclePolicyPolicyDetailsActionCrossRegionCopyRetainRule,
            Map<String, dynamic>
          >(retainRule, (value) => value.toMap()),
      'target': target,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptionConfiguration: pulumi.decodeObjectInput(
        map['encryptionConfiguration'],
        LifecyclePolicyPolicyDetailsActionCrossRegionCopyEncryptionConfiguration
            .fromMap,
      ),
      retainRule: pulumi.decodeOptionalObjectInput(
        map['retainRule'],
        LifecyclePolicyPolicyDetailsActionCrossRegionCopyRetainRule.fromMap,
      ),
      target: pulumi.decodeInput(map['target'], pulumi.decodeString),
    );
  }
}
