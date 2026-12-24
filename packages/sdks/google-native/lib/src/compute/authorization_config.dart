// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rbac_policy.dart';

/// [Deprecated] Authorization configuration provides service-level and method-level access control for a service. control for a service.
class const AuthorizationConfig({
  /// List of RbacPolicies.
  final pulumi.Input<List<RbacPolicy>?>? policies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policies':
          ?pulumi.Input.mapOptionalInputValue<
            List<RbacPolicy>,
            List<Map<String, dynamic>>
          >(
            policies,
            (value) =>
                pulumi.Input.encodeList<RbacPolicy, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policies: pulumi.decodeOptionalInput(
        map['policies'],
        (value) => pulumi.decodeObjectList(value, RbacPolicy.fromMap),
      ),
    );
  }
}
