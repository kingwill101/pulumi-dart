// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_orgpolicy_v2_get_custom_constraint_args_doc}
/// Arguments for getCustomConstraint.
/// {@endtemplate}
/// {@macro pulumi_orgpolicy_v2_get_custom_constraint_args_doc}
class const GetCustomConstraintArgs({
  required final pulumi.Input<String> customConstraintId,
  required final pulumi.Input<String> organizationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customConstraintId': customConstraintId,
      'organizationId': organizationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customConstraintId: pulumi.decodeInput(
        map['customConstraintId'],
        pulumi.decodeString,
      ),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
    );
  }
}
