// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_default_space_settings.dart';
import 'domain_default_user_settings.dart';
import 'domain_domain_settings.dart';
import 'domain_retention_policy.dart';

/// {@template pulumi_sagemaker_domain_domain_args_doc}
/// The set of arguments for Domain.
/// {@endtemplate}
/// {@macro pulumi_sagemaker_domain_domain_args_doc}
class const DomainArgs({
  /// Specifies the VPC used for non-EFS traffic. The default value is `PublicInternetOnly`. Valid values are `PublicInternetOnly` and `VpcOnly`.
  final pulumi.Input<String?>? appNetworkAccessType,

  /// The entity that creates and manages the required security groups for inter-app communication in `VPCOnly` mode. Valid values are `Service` and `Customer`.
  final pulumi.Input<String?>? appSecurityGroupManagement,

  /// The mode of authentication that members use to access the domain. Valid values are `IAM` and `SSO`.
  required final pulumi.Input<String> authMode,

  /// The default space settings. See `defaultSpaceSettings` Block below.
  final pulumi.Input<DomainDefaultSpaceSettings?>? defaultSpaceSettings,

  /// The default user settings. See `defaultUserSettings` Block below.
  required final pulumi.Input<DomainDefaultUserSettings> defaultUserSettings,

  /// The domain name.
  required final pulumi.Input<String> domainName,

  /// The domain settings. See `domainSettings` Block below.
  final pulumi.Input<DomainDomainSettings?>? domainSettings,

  /// The AWS KMS customer managed CMK used to encrypt the EFS volume attached to the domain.
  final pulumi.Input<String?>? kmsKeyId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The retention policy for this domain, which specifies whether resources will be retained after the Domain is deleted. By default, all resources are retained. See `retentionPolicy` Block below.
  final pulumi.Input<DomainRetentionPolicy?>? retentionPolicy,

  /// The VPC subnets that Studio uses for communication.
  required final pulumi.Input<List<String>> subnetIds,

  /// Indicates whether custom tag propagation is supported for the domain. Defaults to `DISABLED`. Valid values are: `ENABLED` and `DISABLED`.
  final pulumi.Input<String?>? tagPropagation,

  /// A map of tags to assign to the resource. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// ID of the VPC that Studio uses for communication.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appNetworkAccessType': ?appNetworkAccessType,
      'appSecurityGroupManagement': ?appSecurityGroupManagement,
      'authMode': authMode,
      'defaultSpaceSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDefaultSpaceSettings,
            Map<String, dynamic>
          >(defaultSpaceSettings, (value) => value.toMap()),
      'defaultUserSettings':
          pulumi.Input.mapInputValue<
            DomainDefaultUserSettings,
            Map<String, dynamic>
          >(defaultUserSettings, (value) => value.toMap()),
      'domainName': domainName,
      'domainSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDomainSettings,
            Map<String, dynamic>
          >(domainSettings, (value) => value.toMap()),
      'kmsKeyId': ?kmsKeyId,
      'region': ?region,
      'retentionPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            DomainRetentionPolicy,
            Map<String, dynamic>
          >(retentionPolicy, (value) => value.toMap()),
      'subnetIds': subnetIds,
      'tagPropagation': ?tagPropagation,
      'tags': ?tags,
      'vpcId': vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appNetworkAccessType: pulumi.decodeOptionalInput(
        map['appNetworkAccessType'],
        pulumi.decodeString,
      ),
      appSecurityGroupManagement: pulumi.decodeOptionalInput(
        map['appSecurityGroupManagement'],
        pulumi.decodeString,
      ),
      authMode: pulumi.decodeInput(map['authMode'], pulumi.decodeString),
      defaultSpaceSettings: pulumi.decodeOptionalObjectInput(
        map['defaultSpaceSettings'],
        DomainDefaultSpaceSettings.fromMap,
      ),
      defaultUserSettings: pulumi.decodeObjectInput(
        map['defaultUserSettings'],
        DomainDefaultUserSettings.fromMap,
      ),
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      domainSettings: pulumi.decodeOptionalObjectInput(
        map['domainSettings'],
        DomainDomainSettings.fromMap,
      ),
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      retentionPolicy: pulumi.decodeOptionalObjectInput(
        map['retentionPolicy'],
        DomainRetentionPolicy.fromMap,
      ),
      subnetIds: pulumi.decodeInput(
        map['subnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tagPropagation: pulumi.decodeOptionalInput(
        map['tagPropagation'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcId: pulumi.decodeInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
