// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'organization_access_grant_principal.dart';

/// Input properties used for looking up and filtering OrganizationAccessGrant resources.
class const OrganizationAccessGrantState({
  /// ARN of the organization access grant.
  final pulumi.Input<String?>? arn,

  /// ID of the CloudWatch Omni organization domain the grant applies to. Changing this forces a new resource.
  final pulumi.Input<String?>? domainId,

  /// Unique ID of the organization access grant.
  final pulumi.Input<String?>? grantId,

  /// Who manages the organization access grant.
  final pulumi.Input<String?>? grantType,

  /// Name of the access grant. Must be 1-64 characters and contain only letters, numbers, underscores (`_`) and hyphens (`-`). Changing this forces a new resource.
  final pulumi.Input<String?>? name,

  /// Permission to grant. Valid value is `ADMIN`. Changing this forces a new resource.
  final pulumi.Input<String?>? permission,

  /// Principal receiving the grant. See below. Changing this forces a new resource.
  ///
  /// The following arguments are optional:
  final pulumi.Input<OrganizationAccessGrantPrincipal?>? principal,

  /// Region where this resource is managed. Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'domainId': ?domainId,
      'grantId': ?grantId,
      'grantType': ?grantType,
      'name': ?name,
      'permission': ?permission,
      'principal':
          ?pulumi.Input.mapOptionalInputValue<
            OrganizationAccessGrantPrincipal,
            Map<String, dynamic>
          >(principal, (value) => value.toMap()),
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      domainId: pulumi.decodeOptionalInput(
        map['domainId'],
        pulumi.decodeString,
      ),
      grantId: pulumi.decodeOptionalInput(map['grantId'], pulumi.decodeString),
      grantType: pulumi.decodeOptionalInput(
        map['grantType'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      permission: pulumi.decodeOptionalInput(
        map['permission'],
        pulumi.decodeString,
      ),
      principal: pulumi.decodeOptionalObjectInput(
        map['principal'],
        OrganizationAccessGrantPrincipal.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
