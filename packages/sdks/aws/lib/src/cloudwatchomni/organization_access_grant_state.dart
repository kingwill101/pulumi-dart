// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'organization_access_grant_principal.dart';

/// Input properties used for looking up and filtering OrganizationAccessGrant resources.
class OrganizationAccessGrantState {
  /// ARN of the organization access grant.
  final pulumi.Input<String?>? arn;
  /// ID of the CloudWatch Omni organization domain the grant applies to. Changing this forces a new resource.
  final pulumi.Input<String?>? domainId;
  /// Unique ID of the organization access grant.
  final pulumi.Input<String?>? grantId;
  /// Who manages the organization access grant.
  final pulumi.Input<String?>? grantType;
  /// Name of the access grant. Must be 1-64 characters and contain only letters, numbers, underscores (`_`) and hyphens (`-`). Changing this forces a new resource.
  final pulumi.Input<String?>? name;
  /// Permission to grant. Valid value is `ADMIN`. Changing this forces a new resource.
  final pulumi.Input<String?>? permission;
  /// Principal receiving the grant. See below. Changing this forces a new resource.
  ///
  /// The following arguments are optional:
  final pulumi.Input<OrganizationAccessGrantPrincipal?>? principal;
  /// Region where this resource is managed. Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region;
  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags;
  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll;

  /// Creates a new [OrganizationAccessGrantState].
  /// [arn] ARN of the organization access grant.
  /// [domainId] ID of the CloudWatch Omni organization domain the grant applies to. Changing this forces a new resource.
  /// [grantId] Unique ID of the organization access grant.
  /// [grantType] Who manages the organization access grant.
  /// [name] Name of the access grant. Must be 1-64 characters and contain only letters, numbers, underscores (`_`) and hyphens (`-`). Changing this forces a new resource.
  /// [permission] Permission to grant. Valid value is `ADMIN`. Changing this forces a new resource.
  /// [principal] Principal receiving the grant. See below. Changing this forces a new resource.
  /// [region] Region where this resource is managed. Defaults to the Region set in the provider configuration.
  /// [tags] Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  /// [tagsAll] Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  const OrganizationAccessGrantState({
    this.arn,
    this.domainId,
    this.grantId,
    this.grantType,
    this.name,
    this.permission,
    this.principal,
    this.region,
    this.tags,
    this.tagsAll,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'domainId': ?domainId,
      'grantId': ?grantId,
      'grantType': ?grantType,
      'name': ?name,
      'permission': ?permission,
      'principal': ?pulumi.Input.mapOptionalInputValue<OrganizationAccessGrantPrincipal, Map<String, dynamic>>(principal, (value) => value.toMap()),
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory OrganizationAccessGrantState.fromMap(Map<String, dynamic> map) {
    return OrganizationAccessGrantState(
      arn: (() { final guardedValue = map['arn']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      domainId: (() { final guardedValue = map['domainId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      grantId: (() { final guardedValue = map['grantId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      grantType: (() { final guardedValue = map['grantType']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      name: (() { final guardedValue = map['name']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      permission: (() { final guardedValue = map['permission']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      principal: (() { final guardedValue = map['principal']; if (guardedValue == null) return null; return pulumi.Input.fromValue(OrganizationAccessGrantPrincipal.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
      region: (() { final guardedValue = map['region']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      tags: (() { final guardedValue = map['tags']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as Map).cast<String, String>()); })(),
      tagsAll: (() { final guardedValue = map['tagsAll']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as Map).cast<String, String>()); })(),
    );
  }
}
