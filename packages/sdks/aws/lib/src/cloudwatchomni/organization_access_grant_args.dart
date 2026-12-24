// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'organization_access_grant_principal.dart';

/// {@template pulumi_cloudwatchomni_organization_access_grant_organization_access_grant_args_doc}
/// The set of arguments for OrganizationAccessGrant.
/// {@endtemplate}
/// {@macro pulumi_cloudwatchomni_organization_access_grant_organization_access_grant_args_doc}
class const OrganizationAccessGrantArgs({
  /// ID of the CloudWatch Omni organization domain the grant applies to. Changing this forces a new resource.
  required final pulumi.Input<String> domainId,

  /// Name of the access grant. Must be 1-64 characters and contain only letters, numbers, underscores (`_`) and hyphens (`-`). Changing this forces a new resource.
  final pulumi.Input<String?>? name,

  /// Permission to grant. Valid value is `ADMIN`. Changing this forces a new resource.
  required final pulumi.Input<String> permission,

  /// Principal receiving the grant. See below. Changing this forces a new resource.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<OrganizationAccessGrantPrincipal> principal,

  /// Region where this resource is managed. Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainId': domainId,
      'name': ?name,
      'permission': permission,
      'principal':
          pulumi.Input.mapInputValue<
            OrganizationAccessGrantPrincipal,
            Map<String, dynamic>
          >(principal, (value) => value.toMap()),
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainId: pulumi.decodeInput(map['domainId'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      permission: pulumi.decodeInput(map['permission'], pulumi.decodeString),
      principal: pulumi.decodeObjectInput(
        map['principal'],
        OrganizationAccessGrantPrincipal.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
