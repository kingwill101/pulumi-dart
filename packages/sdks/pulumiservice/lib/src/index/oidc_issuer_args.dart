// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'auth_policy_definition.dart';

/// {@template pulumi_index_oidc_issuer_args_doc}
/// The set of arguments for OidcIssuer.
/// {@endtemplate}
/// {@macro pulumi_index_oidc_issuer_args_doc}
class const OidcIssuerArgs({
  /// The maximum duration of the Pulumi access token working after an exchange, specified in seconds.
  final pulumi.Input<int?>? maxExpirationSeconds,

  /// Issuer name, up to 255 characters. If omitted, Pulumi generates a name from the resource's logical name plus a random suffix, or follows the stack's [autonaming configuration](https://www.pulumi.com/docs/iac/concepts/resources/names/#autonaming).
  final pulumi.Input<String?>? name,

  /// Organization name.
  required final pulumi.Input<String> organization,

  /// The auth policies for this Oidc Issuer. A new issuer gets a default deny policy. If you leave policies out, or remove them from your program later, the provider leaves the issuer's policies as they are.
  final pulumi.Input<List<AuthPolicyDefinition>?>? policies,

  /// The thumbprints of issuer's TLS certificates. By default, Pulumi will store the thumbprint of the certificate used to serve the OpenID configuration. If the provider uses multiple certificates to serve content, it is required to manually configure these. If you leave thumbprints out, or remove them from your program later, the provider leaves the issuer's thumbprints as they are.
  final pulumi.Input<List<String>?>? thumbprints,

  /// The OIDC issuer URL.
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxExpirationSeconds': ?maxExpirationSeconds,
      'name': ?name,
      'organization': organization,
      'policies':
          ?pulumi.Input.mapOptionalInputValue<
            List<AuthPolicyDefinition>,
            List<Map<String, dynamic>>
          >(
            policies,
            (value) =>
                pulumi.Input.encodeList<
                  AuthPolicyDefinition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'thumbprints': ?thumbprints,
      'url': url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxExpirationSeconds: pulumi.decodeOptionalInput(
        map['maxExpirationSeconds'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      organization: pulumi.decodeInput(
        map['organization'],
        pulumi.decodeString,
      ),
      policies: pulumi.decodeOptionalInput(
        map['policies'],
        (value) => pulumi.decodeObjectList(value, AuthPolicyDefinition.fromMap),
      ),
      thumbprints: pulumi.decodeOptionalInput(
        map['thumbprints'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
    );
  }
}
