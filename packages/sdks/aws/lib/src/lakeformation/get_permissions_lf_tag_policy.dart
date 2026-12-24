// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_permissions_lf_tag_policy_expression.dart';

class const GetPermissionsLfTagPolicy({
  /// Identifier for the Data Catalog. By default, it is the account ID of the caller.
  required final pulumi.Input<String> catalogId,

  /// List of tag conditions that apply to the resource's tag policy. Configuration block for tag conditions that apply to the policy. See `expression` below.
  ///
  /// The following argument is optional:
  required final pulumi.Input<List<GetPermissionsLfTagPolicyExpression>>
  expressions,

  /// Resource type for which the tag policy applies. Valid values are `DATABASE` and `TABLE`.
  required final pulumi.Input<String> resourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogId': catalogId,
      'expressions':
          pulumi.Input.mapInputValue<
            List<GetPermissionsLfTagPolicyExpression>,
            List<Map<String, dynamic>>
          >(
            expressions,
            (value) =>
                pulumi.Input.encodeList<
                  GetPermissionsLfTagPolicyExpression,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceType': resourceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogId: pulumi.decodeInput(map['catalogId'], pulumi.decodeString),
      expressions: pulumi.decodeInput(
        map['expressions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPermissionsLfTagPolicyExpression.fromMap,
        ),
      ),
      resourceType: pulumi.decodeInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
    );
  }
}
