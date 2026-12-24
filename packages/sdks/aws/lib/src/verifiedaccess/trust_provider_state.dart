// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'trust_provider_device_options.dart';
import 'trust_provider_native_application_oidc_options.dart';
import 'trust_provider_oidc_options.dart';
import 'trust_provider_sse_specification.dart';

/// Input properties used for looking up and filtering TrustProvider resources.
class const TrustProviderState({
  /// Description for the AWS Verified Access trust provider.
  final pulumi.Input<String?>? description,

  /// Block of options for device identity based trust providers. See below.
  final pulumi.Input<TrustProviderDeviceOptions?>? deviceOptions,

  /// Type of device-based trust provider.
  final pulumi.Input<String?>? deviceTrustProviderType,

  /// OpenID Connect details for a Native Application OIDC, user-identity based trust provider. See below.
  final pulumi.Input<TrustProviderNativeApplicationOidcOptions?>?
  nativeApplicationOidcOptions,

  /// OpenID Connect details for an oidc-type, user-identity based trust provider. See below.
  final pulumi.Input<TrustProviderOidcOptions?>? oidcOptions,

  /// Identifier to be used when working with policy rules.
  final pulumi.Input<String?>? policyReferenceName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Block of options in use for server side encryption. See below.
  final pulumi.Input<TrustProviderSseSpecification?>? sseSpecification,

  /// Key-value mapping of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Type of trust provider can be either user or device-based.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? trustProviderType,

  /// Type of user-based trust provider.
  final pulumi.Input<String?>? userTrustProviderType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'deviceOptions':
          ?pulumi.Input.mapOptionalInputValue<
            TrustProviderDeviceOptions,
            Map<String, dynamic>
          >(deviceOptions, (value) => value.toMap()),
      'deviceTrustProviderType': ?deviceTrustProviderType,
      'nativeApplicationOidcOptions':
          ?pulumi.Input.mapOptionalInputValue<
            TrustProviderNativeApplicationOidcOptions,
            Map<String, dynamic>
          >(nativeApplicationOidcOptions, (value) => value.toMap()),
      'oidcOptions':
          ?pulumi.Input.mapOptionalInputValue<
            TrustProviderOidcOptions,
            Map<String, dynamic>
          >(oidcOptions, (value) => value.toMap()),
      'policyReferenceName': ?policyReferenceName,
      'region': ?region,
      'sseSpecification':
          ?pulumi.Input.mapOptionalInputValue<
            TrustProviderSseSpecification,
            Map<String, dynamic>
          >(sseSpecification, (value) => value.toMap()),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'trustProviderType': ?trustProviderType,
      'userTrustProviderType': ?userTrustProviderType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      deviceOptions: pulumi.decodeOptionalObjectInput(
        map['deviceOptions'],
        TrustProviderDeviceOptions.fromMap,
      ),
      deviceTrustProviderType: pulumi.decodeOptionalInput(
        map['deviceTrustProviderType'],
        pulumi.decodeString,
      ),
      nativeApplicationOidcOptions: pulumi.decodeOptionalObjectInput(
        map['nativeApplicationOidcOptions'],
        TrustProviderNativeApplicationOidcOptions.fromMap,
      ),
      oidcOptions: pulumi.decodeOptionalObjectInput(
        map['oidcOptions'],
        TrustProviderOidcOptions.fromMap,
      ),
      policyReferenceName: pulumi.decodeOptionalInput(
        map['policyReferenceName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sseSpecification: pulumi.decodeOptionalObjectInput(
        map['sseSpecification'],
        TrustProviderSseSpecification.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      trustProviderType: pulumi.decodeOptionalInput(
        map['trustProviderType'],
        pulumi.decodeString,
      ),
      userTrustProviderType: pulumi.decodeOptionalInput(
        map['userTrustProviderType'],
        pulumi.decodeString,
      ),
    );
  }
}
