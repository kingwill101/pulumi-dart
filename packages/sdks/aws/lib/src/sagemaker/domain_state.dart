// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_default_space_settings.dart';
import 'domain_default_user_settings.dart';
import 'domain_domain_settings.dart';
import 'domain_retention_policy.dart';

/// Input properties used for looking up and filtering Domain resources.
class const DomainState({
  /// Specifies the VPC used for non-EFS traffic. The default value is `PublicInternetOnly`. Valid values are `PublicInternetOnly` and `VpcOnly`.
  final pulumi.Input<String?>? appNetworkAccessType,

  /// The entity that creates and manages the required security groups for inter-app communication in `VPCOnly` mode. Valid values are `Service` and `Customer`.
  final pulumi.Input<String?>? appSecurityGroupManagement,

  /// ARN assigned by AWS to this Domain.
  final pulumi.Input<String?>? arn,

  /// The mode of authentication that members use to access the domain. Valid values are `IAM` and `SSO`.
  final pulumi.Input<String?>? authMode,

  /// The default space settings. See `defaultSpaceSettings` Block below.
  final pulumi.Input<DomainDefaultSpaceSettings?>? defaultSpaceSettings,

  /// The default user settings. See `defaultUserSettings` Block below.
  final pulumi.Input<DomainDefaultUserSettings?>? defaultUserSettings,

  /// The domain name.
  final pulumi.Input<String?>? domainName,

  /// The domain settings. See `domainSettings` Block below.
  final pulumi.Input<DomainDomainSettings?>? domainSettings,

  /// The ID of the Amazon Elastic File System (EFS) managed by this Domain.
  final pulumi.Input<String?>? homeEfsFileSystemId,

  /// The AWS KMS customer managed CMK used to encrypt the EFS volume attached to the domain.
  final pulumi.Input<String?>? kmsKeyId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The retention policy for this domain, which specifies whether resources will be retained after the Domain is deleted. By default, all resources are retained. See `retentionPolicy` Block below.
  final pulumi.Input<DomainRetentionPolicy?>? retentionPolicy,

  /// The ID of the security group that authorizes traffic between the RSessionGateway apps and the RStudioServerPro app.
  final pulumi.Input<String?>? securityGroupIdForDomainBoundary,

  /// The ARN of the application managed by SageMaker AI in IAM Identity Center. This value is only returned for domains created after September 19, 2023.
  final pulumi.Input<String?>? singleSignOnApplicationArn,

  /// The SSO managed application instance ID.
  final pulumi.Input<String?>? singleSignOnManagedApplicationInstanceId,

  /// The VPC subnets that Studio uses for communication.
  final pulumi.Input<List<String>?>? subnetIds,

  /// Indicates whether custom tag propagation is supported for the domain. Defaults to `DISABLED`. Valid values are: `ENABLED` and `DISABLED`.
  final pulumi.Input<String?>? tagPropagation,

  /// A map of tags to assign to the resource. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// The domain's URL.
  final pulumi.Input<String?>? url,

  /// ID of the VPC that Studio uses for communication.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appNetworkAccessType': ?appNetworkAccessType,
      'appSecurityGroupManagement': ?appSecurityGroupManagement,
      'arn': ?arn,
      'authMode': ?authMode,
      'defaultSpaceSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDefaultSpaceSettings,
            Map<String, dynamic>
          >(defaultSpaceSettings, (value) => value.toMap()),
      'defaultUserSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDefaultUserSettings,
            Map<String, dynamic>
          >(defaultUserSettings, (value) => value.toMap()),
      'domainName': ?domainName,
      'domainSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDomainSettings,
            Map<String, dynamic>
          >(domainSettings, (value) => value.toMap()),
      'homeEfsFileSystemId': ?homeEfsFileSystemId,
      'kmsKeyId': ?kmsKeyId,
      'region': ?region,
      'retentionPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            DomainRetentionPolicy,
            Map<String, dynamic>
          >(retentionPolicy, (value) => value.toMap()),
      'securityGroupIdForDomainBoundary': ?securityGroupIdForDomainBoundary,
      'singleSignOnApplicationArn': ?singleSignOnApplicationArn,
      'singleSignOnManagedApplicationInstanceId':
          ?singleSignOnManagedApplicationInstanceId,
      'subnetIds': ?subnetIds,
      'tagPropagation': ?tagPropagation,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'url': ?url,
      'vpcId': ?vpcId,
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
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      authMode: pulumi.decodeOptionalInput(
        map['authMode'],
        pulumi.decodeString,
      ),
      defaultSpaceSettings: pulumi.decodeOptionalObjectInput(
        map['defaultSpaceSettings'],
        DomainDefaultSpaceSettings.fromMap,
      ),
      defaultUserSettings: pulumi.decodeOptionalObjectInput(
        map['defaultUserSettings'],
        DomainDefaultUserSettings.fromMap,
      ),
      domainName: pulumi.decodeOptionalInput(
        map['domainName'],
        pulumi.decodeString,
      ),
      domainSettings: pulumi.decodeOptionalObjectInput(
        map['domainSettings'],
        DomainDomainSettings.fromMap,
      ),
      homeEfsFileSystemId: pulumi.decodeOptionalInput(
        map['homeEfsFileSystemId'],
        pulumi.decodeString,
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
      securityGroupIdForDomainBoundary: pulumi.decodeOptionalInput(
        map['securityGroupIdForDomainBoundary'],
        pulumi.decodeString,
      ),
      singleSignOnApplicationArn: pulumi.decodeOptionalInput(
        map['singleSignOnApplicationArn'],
        pulumi.decodeString,
      ),
      singleSignOnManagedApplicationInstanceId: pulumi.decodeOptionalInput(
        map['singleSignOnManagedApplicationInstanceId'],
        pulumi.decodeString,
      ),
      subnetIds: pulumi.decodeOptionalInput(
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
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
