// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'trusted_token_issuer_trusted_token_issuer_configuration.dart';

/// {@template pulumi_ssoadmin_trusted_token_issuer_trusted_token_issuer_args_doc}
/// The set of arguments for TrustedTokenIssuer.
/// {@endtemplate}
/// {@macro pulumi_ssoadmin_trusted_token_issuer_trusted_token_issuer_args_doc}
class const TrustedTokenIssuerArgs({
  /// A unique, case-sensitive ID that you provide to ensure the idempotency of the request. AWS generates a random value when not provided.
  final pulumi.Input<String?>? clientToken,

  /// ARN of the instance of IAM Identity Center.
  required final pulumi.Input<String> instanceArn,

  /// Name of the trusted token issuer.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value mapping of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A block that specifies settings that apply to the trusted token issuer, these change depending on the type you specify in `trustedTokenIssuerType`. Documented below.
  required final pulumi.Input<TrustedTokenIssuerTrustedTokenIssuerConfiguration>
  trustedTokenIssuerConfiguration,

  /// Specifies the type of the trusted token issuer. Valid values are `OIDC_JWT`
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> trustedTokenIssuerType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientToken': ?clientToken,
      'instanceArn': instanceArn,
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
      'trustedTokenIssuerConfiguration':
          pulumi.Input.mapInputValue<
            TrustedTokenIssuerTrustedTokenIssuerConfiguration,
            Map<String, dynamic>
          >(trustedTokenIssuerConfiguration, (value) => value.toMap()),
      'trustedTokenIssuerType': trustedTokenIssuerType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientToken: pulumi.decodeOptionalInput(
        map['clientToken'],
        pulumi.decodeString,
      ),
      instanceArn: pulumi.decodeInput(map['instanceArn'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      trustedTokenIssuerConfiguration: pulumi.decodeObjectInput(
        map['trustedTokenIssuerConfiguration'],
        TrustedTokenIssuerTrustedTokenIssuerConfiguration.fromMap,
      ),
      trustedTokenIssuerType: pulumi.decodeInput(
        map['trustedTokenIssuerType'],
        pulumi.decodeString,
      ),
    );
  }
}
