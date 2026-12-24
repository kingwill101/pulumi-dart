// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity_provider_config_oidc.dart';

/// {@template pulumi_eks_identity_provider_config_identity_provider_config_args_doc}
/// The set of arguments for IdentityProviderConfig.
/// {@endtemplate}
/// {@macro pulumi_eks_identity_provider_config_identity_provider_config_args_doc}
class const IdentityProviderConfigArgs({
  /// Name of the EKS Cluster.
  required final pulumi.Input<String> clusterName,

  /// Nested attribute containing [OpenID Connect](https://openid.net/connect/) identity provider information for the cluster. Detailed below.
  required final pulumi.Input<IdentityProviderConfigOidc> oidc,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': clusterName,
      'oidc':
          pulumi.Input.mapInputValue<
            IdentityProviderConfigOidc,
            Map<String, dynamic>
          >(oidc, (value) => value.toMap()),
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      oidc: pulumi.decodeObjectInput(
        map['oidc'],
        IdentityProviderConfigOidc.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
