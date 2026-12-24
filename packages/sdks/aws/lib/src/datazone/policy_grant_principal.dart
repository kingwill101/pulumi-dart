// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_grant_principal_domain_unit.dart';
import 'policy_grant_principal_group.dart';
import 'policy_grant_principal_project.dart';
import 'policy_grant_principal_user.dart';

class const PolicyGrantPrincipal({
  /// Domain unit principal. See `domainUnit` Block below.
  final pulumi.Input<PolicyGrantPrincipalDomainUnit?>? domainUnit,

  /// Group principal. See `group` Block below.
  final pulumi.Input<PolicyGrantPrincipalGroup?>? group,

  /// Project principal. See `project` Block below.
  final pulumi.Input<PolicyGrantPrincipalProject?>? project,

  /// User principal. See `user` Block below.
  final pulumi.Input<PolicyGrantPrincipalUser?>? user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainUnit':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyGrantPrincipalDomainUnit,
            Map<String, dynamic>
          >(domainUnit, (value) => value.toMap()),
      'group':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyGrantPrincipalGroup,
            Map<String, dynamic>
          >(group, (value) => value.toMap()),
      'project':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyGrantPrincipalProject,
            Map<String, dynamic>
          >(project, (value) => value.toMap()),
      'user':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyGrantPrincipalUser,
            Map<String, dynamic>
          >(user, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainUnit: pulumi.decodeOptionalObjectInput(
        map['domainUnit'],
        PolicyGrantPrincipalDomainUnit.fromMap,
      ),
      group: pulumi.decodeOptionalObjectInput(
        map['group'],
        PolicyGrantPrincipalGroup.fromMap,
      ),
      project: pulumi.decodeOptionalObjectInput(
        map['project'],
        PolicyGrantPrincipalProject.fromMap,
      ),
      user: pulumi.decodeOptionalObjectInput(
        map['user'],
        PolicyGrantPrincipalUser.fromMap,
      ),
    );
  }
}
