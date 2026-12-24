// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iam_open_id_connect_provider_open_id_connect_provider_args_doc}
/// The set of arguments for OpenIdConnectProvider.
/// {@endtemplate}
/// {@macro pulumi_iam_open_id_connect_provider_open_id_connect_provider_args_doc}
class const OpenIdConnectProviderArgs({
  /// List of client IDs (audiences) that identify the application registered with the OpenID Connect provider. This is the value sent as the `clientId` parameter in OAuth requests.
  required final pulumi.Input<List<String>> clientIdLists,

  /// Map of resource tags for the IAM OIDC provider. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// List of server certificate thumbprints for the OpenID Connect (OIDC) identity provider's server certificate(s). For certain OIDC identity providers (e.g., Auth0, GitHub, GitLab, Google, or those using an Amazon S3-hosted JWKS endpoint), AWS relies on its own library of trusted root certificate authorities (CAs) for validation instead of using any configured thumbprints. In these cases, any configured `thumbprintList` is retained in the configuration but not used for verification. For other IdPs, if no `thumbprintList` is provided, IAM automatically retrieves and uses the top intermediate CA thumbprint from the OIDC IdP server certificate. However, if a `thumbprintList` is initially configured and later removed, Terraform does not prompt IAM to retrieve a thumbprint the same way. Instead, it continues using the original thumbprint list from the initial configuration. This differs from the behavior when creating an `aws.iam.OpenIdConnectProvider` without a `thumbprintList`.
  final pulumi.Input<List<String>?>? thumbprintLists,

  /// URL of the identity provider, corresponding to the `iss` claim.
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientIdLists': clientIdLists,
      'tags': ?tags,
      'thumbprintLists': ?thumbprintLists,
      'url': url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientIdLists: pulumi.decodeInput(
        map['clientIdLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      thumbprintLists: pulumi.decodeOptionalInput(
        map['thumbprintLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
    );
  }
}
