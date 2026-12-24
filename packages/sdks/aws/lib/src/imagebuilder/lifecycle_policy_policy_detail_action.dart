// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'lifecycle_policy_policy_detail_action_include_resources.dart';

class const LifecyclePolicyPolicyDetailAction({
  /// Specifies the resources that the lifecycle policy applies to. Detailed below.
  final pulumi.Input<LifecyclePolicyPolicyDetailActionIncludeResources?>?
  includeResources,

  /// Specifies the lifecycle action to take. Valid values: `DELETE`, `DEPRECATE` or `DISABLE`.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'includeResources':
          ?pulumi.Input.mapOptionalInputValue<
            LifecyclePolicyPolicyDetailActionIncludeResources,
            Map<String, dynamic>
          >(includeResources, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      includeResources: pulumi.decodeOptionalObjectInput(
        map['includeResources'],
        LifecyclePolicyPolicyDetailActionIncludeResources.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
