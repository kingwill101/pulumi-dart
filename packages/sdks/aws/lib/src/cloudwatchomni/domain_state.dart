// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_identity_provider_configuration.dart';

/// Input properties used for looking up and filtering Domain resources.
class const DomainState({
  /// ARN of the domain.
  final pulumi.Input<String?>? arn,

  /// Additional endpoint URLs derived from the domain name.
  final pulumi.Input<List<String>?>? customEndpointUrls,

  /// HTTPS endpoint URL for accessing the domain.
  final pulumi.Input<String?>? domainEndpointUrl,

  /// Unique identifier of the domain.
  final pulumi.Input<String?>? domainId,

  /// ARN of the IAM Identity Center application. Only set when `identityProviders` includes `IDC`.
  final pulumi.Input<String?>? identityCenterApplicationArn,

  /// Identity provider configuration. Required when `identityProviders` includes `IDC`. See below.
  final pulumi.Input<DomainIdentityProviderConfiguration?>?
  identityProviderConfiguration,

  /// Set of identity providers that users can sign in with. Valid values: `IAM`, `IDC`.
  final pulumi.Input<List<String>?>? identityProviders,

  /// Name of the domain. Must be 3-63 characters, contain only lowercase letters, numbers, and hyphens, begin and end with a letter or number, and not contain consecutive hyphens. Changing the name changes the domain's custom endpoint URLs.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'customEndpointUrls': ?customEndpointUrls,
      'domainEndpointUrl': ?domainEndpointUrl,
      'domainId': ?domainId,
      'identityCenterApplicationArn': ?identityCenterApplicationArn,
      'identityProviderConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            DomainIdentityProviderConfiguration,
            Map<String, dynamic>
          >(identityProviderConfiguration, (value) => value.toMap()),
      'identityProviders': ?identityProviders,
      'name': ?name,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      customEndpointUrls: pulumi.decodeOptionalInput(
        map['customEndpointUrls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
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
        DomainIdentityProviderConfiguration.fromMap,
      ),
      identityProviders: pulumi.decodeOptionalInput(
        map['identityProviders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
