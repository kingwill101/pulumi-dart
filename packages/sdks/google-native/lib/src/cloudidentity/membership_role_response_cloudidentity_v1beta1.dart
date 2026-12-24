// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'expiry_detail_response_cloudidentity_v1beta1.dart';
import 'restriction_evaluations_response_cloudidentity_v1beta1.dart';

/// A membership role within the Cloud Identity Groups API. A `MembershipRole` defines the privileges granted to a `Membership`.
class const MembershipRoleResponseCloudidentityV1beta1({
  /// The expiry details of the `MembershipRole`. Expiry details are only supported for `MEMBER` `MembershipRoles`. May be set if `name` is `MEMBER`. Must not be set if `name` is any other value.
  required final pulumi.Input<ExpiryDetailResponseCloudidentityV1beta1>
  expiryDetail,

  /// The name of the `MembershipRole`. Must be one of `OWNER`, `MANAGER`, `MEMBER`.
  required final pulumi.Input<String> name,

  /// Evaluations of restrictions applied to parent group on this membership.
  required final pulumi.Input<
    RestrictionEvaluationsResponseCloudidentityV1beta1
  >
  restrictionEvaluations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expiryDetail':
          pulumi.Input.mapInputValue<
            ExpiryDetailResponseCloudidentityV1beta1,
            Map<String, dynamic>
          >(expiryDetail, (value) => value.toMap()),
      'name': name,
      'restrictionEvaluations':
          pulumi.Input.mapInputValue<
            RestrictionEvaluationsResponseCloudidentityV1beta1,
            Map<String, dynamic>
          >(restrictionEvaluations, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expiryDetail: pulumi.decodeObjectInput(
        map['expiryDetail'],
        ExpiryDetailResponseCloudidentityV1beta1.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      restrictionEvaluations: pulumi.decodeObjectInput(
        map['restrictionEvaluations'],
        RestrictionEvaluationsResponseCloudidentityV1beta1.fromMap,
      ),
    );
  }
}
