// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'posture_policy_set_policy_constraint_security_health_analytics_custom_module_config.dart';

class const PosturePolicySetPolicyConstraintSecurityHealthAnalyticsCustomModule({
  /// Custom module details.
  /// Structure is documented below.
  required final pulumi.Input<
    PosturePolicySetPolicyConstraintSecurityHealthAnalyticsCustomModuleConfig
  >
  config,

  /// The display name of the Security Health Analytics custom module. This
  /// display name becomes the finding category for all findings that are
  /// returned by this custom module.
  final pulumi.Input<String?>? displayName,

  /// (Output)
  /// A server generated id of custom module.
  final pulumi.Input<String?>? id,

  /// The state of enablement for the module at its level of the resource hierarchy.
  /// Possible values are: `ENABLEMENT_STATE_UNSPECIFIED`, `ENABLED`, `DISABLED`.
  final pulumi.Input<String?>? moduleEnablementState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'config':
          pulumi.Input.mapInputValue<
            PosturePolicySetPolicyConstraintSecurityHealthAnalyticsCustomModuleConfig,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'displayName': ?displayName,
      'id': ?id,
      'moduleEnablementState': ?moduleEnablementState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeObjectInput(
        map['config'],
        PosturePolicySetPolicyConstraintSecurityHealthAnalyticsCustomModuleConfig
            .fromMap,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      moduleEnablementState: pulumi.decodeOptionalInput(
        map['moduleEnablementState'],
        pulumi.decodeString,
      ),
    );
  }
}
