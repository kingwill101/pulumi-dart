// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_service_principal_args_doc}
/// The set of arguments for ServicePrincipal.
/// {@endtemplate}
/// {@macro pulumi_index_service_principal_args_doc}
class ServicePrincipalArgs {
  /// The service principal's display name, unique (ignoring case) among the organization's service principals. Up to 255 characters: ASCII letters, digits, spaces, hyphens, underscores and periods, starting with a letter or digit. Changing it renames the service principal in place.
  ///
  /// If omitted, Pulumi generates a name from the resource's logical name plus a random suffix, or follows the stack's [autonaming configuration](https://www.pulumi.com/docs/iac/concepts/resources/names/#autonaming).
  final pulumi.Input<String?>? name;
  /// The organization's name.
  final pulumi.Input<String> organizationName;
  /// The IDs of the organization-wide roles the service principal holds. Use `getOrganizationRole` to look up a role's ID by its name. Organizations with custom roles can assign any number of custom roles and the built-in Admin, Maintainer, Builder and Reader roles. Without custom roles, a service principal holds at most one of the Reader, Maintainer and Admin roles. Omit it, or leave it empty, for a service principal whose only access is its entity access.
  final pulumi.Input<List<String>?>? roleIds;

  /// Creates a new [ServicePrincipalArgs].
  /// [name] The service principal's display name, unique (ignoring case) among the organization's service principals. Up to 255 characters: ASCII letters, digits, spaces, hyphens, underscores and periods, starting with a letter or digit. Changing it renames the service principal in place.
  /// [organizationName] The organization's name.
  /// [roleIds] The IDs of the organization-wide roles the service principal holds. Use `getOrganizationRole` to look up a role's ID by its name. Organizations with custom roles can assign any number of custom roles and the built-in Admin, Maintainer, Builder and Reader roles. Without custom roles, a service principal holds at most one of the Reader, Maintainer and Admin roles. Omit it, or leave it empty, for a service principal whose only access is its entity access.
  const ServicePrincipalArgs({
    this.name,
    required this.organizationName,
    this.roleIds,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'organizationName': organizationName,
      'roleIds': ?roleIds,
    };
  }

  factory ServicePrincipalArgs.fromMap(Map<String, dynamic> map) {
    return ServicePrincipalArgs(
      name: (() { final guardedValue = map['name']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      organizationName: pulumi.Input.fromValue(map['organizationName'] as String),
      roleIds: (() { final guardedValue = map['roleIds']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as List).cast<String>()); })(),
    );
  }
}
