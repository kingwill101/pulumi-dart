// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity_provider_config_oidc.dart';

/// Input properties used for looking up and filtering IdentityProviderConfig resources.
class const IdentityProviderConfigState({
  /// ARN of the EKS Identity Provider Configuration.
  final pulumi.Input<String?>? arn,

  /// Name of the EKS Cluster.
  final pulumi.Input<String?>? clusterName,
  final pulumi.Input<String?>? identityProviderConfigName,

  /// Nested attribute containing [OpenID Connect](https://openid.net/connect/) identity provider information for the cluster. Detailed below.
  final pulumi.Input<IdentityProviderConfigOidc?>? oidc,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Status of the EKS Identity Provider Configuration.
  final pulumi.Input<String?>? status,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'clusterName': ?clusterName,
      'identityProviderConfigName': ?identityProviderConfigName,
      'oidc':
          ?pulumi.Input.mapOptionalInputValue<
            IdentityProviderConfigOidc,
            Map<String, dynamic>
          >(oidc, (value) => value.toMap()),
      'region': ?region,
      'status': ?status,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      clusterName: pulumi.decodeOptionalInput(
        map['clusterName'],
        pulumi.decodeString,
      ),
      identityProviderConfigName: pulumi.decodeOptionalInput(
        map['identityProviderConfigName'],
        pulumi.decodeString,
      ),
      oidc: pulumi.decodeOptionalObjectInput(
        map['oidc'],
        IdentityProviderConfigOidc.fromMap,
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
