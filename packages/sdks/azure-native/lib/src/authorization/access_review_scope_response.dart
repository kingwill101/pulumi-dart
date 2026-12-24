// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Descriptor for what needs to be reviewed
class const AccessReviewScopeResponse({
  /// The role assignment state eligible/active to review
  required final pulumi.Input<String> assignmentState,

  /// This is used to indicate the resource id(s) to exclude
  final pulumi.Input<String?>? excludeResourceId,

  /// This is used to indicate the role definition id(s) to exclude
  final pulumi.Input<String?>? excludeRoleDefinitionId,

  /// Flag to indicate whether to expand nested memberships or not.
  final pulumi.Input<bool?>? expandNestedMemberships,

  /// Duration users are inactive for. The value should be in ISO  8601 format (http://en.wikipedia.org/wiki/ISO_8601#Durations).This code can be used to convert TimeSpan to a valid interval string: XmlConvert.ToString(new TimeSpan(hours, minutes, seconds))
  final pulumi.Input<String?>? inactiveDuration,

  /// Flag to indicate whether to expand nested memberships or not.
  final pulumi.Input<bool?>? includeAccessBelowResource,

  /// Flag to indicate whether to expand nested memberships or not.
  final pulumi.Input<bool?>? includeInheritedAccess,

  /// The identity type user/servicePrincipal to review
  required final pulumi.Input<String> principalType,

  /// ResourceId in which this review is getting created
  required final pulumi.Input<String> resourceId,

  /// This is used to indicate the role being reviewed
  required final pulumi.Input<String> roleDefinitionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assignmentState': assignmentState,
      'excludeResourceId': ?excludeResourceId,
      'excludeRoleDefinitionId': ?excludeRoleDefinitionId,
      'expandNestedMemberships': ?expandNestedMemberships,
      'inactiveDuration': ?inactiveDuration,
      'includeAccessBelowResource': ?includeAccessBelowResource,
      'includeInheritedAccess': ?includeInheritedAccess,
      'principalType': principalType,
      'resourceId': resourceId,
      'roleDefinitionId': roleDefinitionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assignmentState: pulumi.decodeInput(
        map['assignmentState'],
        pulumi.decodeString,
      ),
      excludeResourceId: pulumi.decodeOptionalInput(
        map['excludeResourceId'],
        pulumi.decodeString,
      ),
      excludeRoleDefinitionId: pulumi.decodeOptionalInput(
        map['excludeRoleDefinitionId'],
        pulumi.decodeString,
      ),
      expandNestedMemberships: pulumi.decodeOptionalInput(
        map['expandNestedMemberships'],
        pulumi.decodeBool,
      ),
      inactiveDuration: pulumi.decodeOptionalInput(
        map['inactiveDuration'],
        pulumi.decodeString,
      ),
      includeAccessBelowResource: pulumi.decodeOptionalInput(
        map['includeAccessBelowResource'],
        pulumi.decodeBool,
      ),
      includeInheritedAccess: pulumi.decodeOptionalInput(
        map['includeInheritedAccess'],
        pulumi.decodeBool,
      ),
      principalType: pulumi.decodeInput(
        map['principalType'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeInput(map['resourceId'], pulumi.decodeString),
      roleDefinitionId: pulumi.decodeInput(
        map['roleDefinitionId'],
        pulumi.decodeString,
      ),
    );
  }
}
