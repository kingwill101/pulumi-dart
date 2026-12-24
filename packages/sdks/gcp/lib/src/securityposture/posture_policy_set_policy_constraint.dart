// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'posture_policy_set_policy_constraint_org_policy_constraint.dart';
import 'posture_policy_set_policy_constraint_org_policy_constraint_custom.dart';
import 'posture_policy_set_policy_constraint_security_health_analytics_custom_module.dart';
import 'posture_policy_set_policy_constraint_security_health_analytics_module.dart';

class const PosturePolicySetPolicyConstraint({
  /// Organization policy canned constraint definition.
  /// Structure is documented below.
  final pulumi.Input<PosturePolicySetPolicyConstraintOrgPolicyConstraint?>?
  orgPolicyConstraint,

  /// Organization policy custom constraint policy definition.
  /// Structure is documented below.
  final pulumi.Input<
    PosturePolicySetPolicyConstraintOrgPolicyConstraintCustom?
  >?
  orgPolicyConstraintCustom,

  /// Definition of Security Health Analytics Custom Module.
  /// Structure is documented below.
  final pulumi.Input<
    PosturePolicySetPolicyConstraintSecurityHealthAnalyticsCustomModule?
  >?
  securityHealthAnalyticsCustomModule,

  /// Security Health Analytics built-in detector definition.
  /// Structure is documented below.
  final pulumi.Input<
    PosturePolicySetPolicyConstraintSecurityHealthAnalyticsModule?
  >?
  securityHealthAnalyticsModule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'orgPolicyConstraint':
          ?pulumi.Input.mapOptionalInputValue<
            PosturePolicySetPolicyConstraintOrgPolicyConstraint,
            Map<String, dynamic>
          >(orgPolicyConstraint, (value) => value.toMap()),
      'orgPolicyConstraintCustom':
          ?pulumi.Input.mapOptionalInputValue<
            PosturePolicySetPolicyConstraintOrgPolicyConstraintCustom,
            Map<String, dynamic>
          >(orgPolicyConstraintCustom, (value) => value.toMap()),
      'securityHealthAnalyticsCustomModule':
          ?pulumi.Input.mapOptionalInputValue<
            PosturePolicySetPolicyConstraintSecurityHealthAnalyticsCustomModule,
            Map<String, dynamic>
          >(securityHealthAnalyticsCustomModule, (value) => value.toMap()),
      'securityHealthAnalyticsModule':
          ?pulumi.Input.mapOptionalInputValue<
            PosturePolicySetPolicyConstraintSecurityHealthAnalyticsModule,
            Map<String, dynamic>
          >(securityHealthAnalyticsModule, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      orgPolicyConstraint: pulumi.decodeOptionalObjectInput(
        map['orgPolicyConstraint'],
        PosturePolicySetPolicyConstraintOrgPolicyConstraint.fromMap,
      ),
      orgPolicyConstraintCustom: pulumi.decodeOptionalObjectInput(
        map['orgPolicyConstraintCustom'],
        PosturePolicySetPolicyConstraintOrgPolicyConstraintCustom.fromMap,
      ),
      securityHealthAnalyticsCustomModule: pulumi.decodeOptionalObjectInput(
        map['securityHealthAnalyticsCustomModule'],
        PosturePolicySetPolicyConstraintSecurityHealthAnalyticsCustomModule
            .fromMap,
      ),
      securityHealthAnalyticsModule: pulumi.decodeOptionalObjectInput(
        map['securityHealthAnalyticsModule'],
        PosturePolicySetPolicyConstraintSecurityHealthAnalyticsModule.fromMap,
      ),
    );
  }
}
