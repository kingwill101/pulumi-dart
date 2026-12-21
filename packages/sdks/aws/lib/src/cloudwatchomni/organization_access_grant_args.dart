// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'organization_access_grant_principal.dart';

/// {@template pulumi_cloudwatchomni_organization_access_grant_organization_access_grant_args_doc}
/// The set of arguments for OrganizationAccessGrant.
/// {@endtemplate}
/// {@macro pulumi_cloudwatchomni_organization_access_grant_organization_access_grant_args_doc}
class OrganizationAccessGrantArgs {
  /// ID of the CloudWatch Omni organization domain the grant applies to. Changing this forces a new resource.
  final pulumi.Input<String> domainId;
  /// Name of the access grant. Must be 1-64 characters and contain only letters, numbers, underscores (`_`) and hyphens (`-`). Changing this forces a new resource.
  final pulumi.Input<String?>? name;
  /// Permission to grant. Valid value is `ADMIN`. Changing this forces a new resource.
  final pulumi.Input<String> permission;
  /// Principal receiving the grant. See below. Changing this forces a new resource.
  ///
  /// The following arguments are optional:
  final pulumi.Input<OrganizationAccessGrantPrincipal> principal;
  /// Region where this resource is managed. Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region;
  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags;

  /// Creates a new [OrganizationAccessGrantArgs].
  /// [domainId] ID of the CloudWatch Omni organization domain the grant applies to. Changing this forces a new resource.
  /// [name] Name of the access grant. Must be 1-64 characters and contain only letters, numbers, underscores (`_`) and hyphens (`-`). Changing this forces a new resource.
  /// [permission] Permission to grant. Valid value is `ADMIN`. Changing this forces a new resource.
  /// [principal] Principal receiving the grant. See below. Changing this forces a new resource.
  /// [region] Region where this resource is managed. Defaults to the Region set in the provider configuration.
  /// [tags] Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  const OrganizationAccessGrantArgs({
    required this.domainId,
    this.name,
    required this.permission,
    required this.principal,
    this.region,
    this.tags,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainId': domainId,
      'name': ?name,
      'permission': permission,
      'principal': pulumi.Input.mapInputValue<OrganizationAccessGrantPrincipal, Map<String, dynamic>>(principal, (value) => value.toMap()),
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory OrganizationAccessGrantArgs.fromMap(Map<String, dynamic> map) {
    return OrganizationAccessGrantArgs(
      domainId: pulumi.Input.fromValue(map['domainId'] as String),
      name: (() { final guardedValue = map['name']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      permission: pulumi.Input.fromValue(map['permission'] as String),
      principal: pulumi.Input.fromValue(OrganizationAccessGrantPrincipal.fromMap((map['principal']! as Map).cast<String, dynamic>())),
      region: (() { final guardedValue = map['region']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      tags: (() { final guardedValue = map['tags']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as Map).cast<String, String>()); })(),
    );
  }
}
