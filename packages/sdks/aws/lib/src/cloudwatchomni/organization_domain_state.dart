// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'organization_domain_identity_provider_configuration.dart';

/// Input properties used for looking up and filtering OrganizationDomain resources.
class const OrganizationDomainState({
  /// ARN of the organization domain.
  final pulumi.Input<String?>? arn,

  /// Additional endpoint URLs derived from the domain name.
  final pulumi.Input<List<String>?>? customEndpointUrls,

  /// ARN of the IAM role that CloudWatch Omni assumes to access the organization. The role must be in the management account, trust `cloudwatch.amazonaws.com` for `sts:AssumeRole` and `sts:TagSession`, and have the `CloudWatchOmniDomainAccessPolicy` AWS managed policy attached.
  final pulumi.Input<String?>? domainAccessRoleArn,

  /// HTTPS endpoint URL for accessing the domain.
  final pulumi.Input<String?>? domainEndpointUrl,

  /// Unique identifier of the organization domain.
  final pulumi.Input<String?>? domainId,

  /// ARN of the IAM Identity Center application. Only set when `identityProviders` includes `IDC`.
  final pulumi.Input<String?>? identityCenterApplicationArn,

  /// Identity provider configuration. Required when `identityProviders` includes `IDC`. See below.
  final pulumi.Input<OrganizationDomainIdentityProviderConfiguration?>?
  identityProviderConfiguration,

  /// Set of identity providers that users can sign in with. Valid values: `IAM`, `IDC`.
  final pulumi.Input<List<String>?>? identityProviders,

  /// Name of the domain. Must be 3-63 characters, contain only lowercase letters, numbers, and hyphens, begin and end with a letter or number, and not contain consecutive hyphens. Changing the name changes the domain's custom endpoint URLs.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// ID of the organization that the domain belongs to.
  final pulumi.Input<String?>? organizationId,

  /// ID of the management account that owns the domain.
  final pulumi.Input<String?>? ownerAccountId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Status of the domain.
  final pulumi.Input<String?>? status,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'customEndpointUrls': ?customEndpointUrls,
      'domainAccessRoleArn': ?domainAccessRoleArn,
      'domainEndpointUrl': ?domainEndpointUrl,
      'domainId': ?domainId,
      'identityCenterApplicationArn': ?identityCenterApplicationArn,
      'identityProviderConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            OrganizationDomainIdentityProviderConfiguration,
            Map<String, dynamic>
          >(identityProviderConfiguration, (value) => value.toMap()),
      'identityProviders': ?identityProviders,
      'name': ?name,
      'organizationId': ?organizationId,
      'ownerAccountId': ?ownerAccountId,
      'region': ?region,
      'status': ?status,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      customEndpointUrls: pulumi.decodeOptionalInput(
        map['customEndpointUrls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      domainAccessRoleArn: pulumi.decodeOptionalInput(
        map['domainAccessRoleArn'],
        pulumi.decodeString,
      ),
      domainEndpointUrl: pulumi.decodeOptionalInput(
        map['domainEndpointUrl'],
        pulumi.decodeString,
      ),
      domainId: pulumi.decodeOptionalInput(
        map['domainId'],
        pulumi.decodeString,
      ),
      identityCenterApplicationArn: pulumi.decodeOptionalInput(
        map['identityCenterApplicationArn'],
        pulumi.decodeString,
      ),
      identityProviderConfiguration: pulumi.decodeOptionalObjectInput(
        map['identityProviderConfiguration'],
        OrganizationDomainIdentityProviderConfiguration.fromMap,
      ),
      identityProviders: pulumi.decodeOptionalInput(
        map['identityProviders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      organizationId: pulumi.decodeOptionalInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      ownerAccountId: pulumi.decodeOptionalInput(
        map['ownerAccountId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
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
