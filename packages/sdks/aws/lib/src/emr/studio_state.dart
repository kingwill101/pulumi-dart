// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Studio resources.
class const StudioState({
  /// ARN of the studio.
  final pulumi.Input<String?>? arn,

  /// Specifies whether the Studio authenticates users using IAM or Amazon Web Services SSO. Valid values are `SSO` or `IAM`.
  final pulumi.Input<String?>? authMode,

  /// The Amazon S3 location to back up Amazon EMR Studio Workspaces and notebook files.
  final pulumi.Input<String?>? defaultS3Location,

  /// A detailed description of the Amazon EMR Studio.
  final pulumi.Input<String?>? description,

  /// The AWS KMS key identifier (ARN) used to encrypt Amazon EMR Studio workspace and notebook files when backed up to Amazon S3.
  final pulumi.Input<String?>? encryptionKeyArn,

  /// The ID of the Amazon EMR Studio Engine security group. The Engine security group allows inbound network traffic from the Workspace security group, and it must be in the same VPC specified by `vpcId`.
  final pulumi.Input<String?>? engineSecurityGroupId,

  /// The authentication endpoint of your identity provider (IdP). Specify this value when you use IAM authentication and want to let federated users log in to a Studio with the Studio URL and credentials from your IdP. Amazon EMR Studio redirects users to this endpoint to enter credentials.
  final pulumi.Input<String?>? idpAuthUrl,

  /// The name that your identity provider (IdP) uses for its RelayState parameter. For example, RelayState or TargetSource. Specify this value when you use IAM authentication and want to let federated users log in to a Studio using the Studio URL. The RelayState parameter differs by IdP.
  final pulumi.Input<String?>? idpRelayStateParameterName,

  /// A descriptive name for the Amazon EMR Studio.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The IAM role that the Amazon EMR Studio assumes. The service role provides a way for Amazon EMR Studio to interoperate with other Amazon Web Services services.
  final pulumi.Input<String?>? serviceRole,

  /// A list of subnet IDs to associate with the Amazon EMR Studio. A Studio can have a maximum of 5 subnets. The subnets must belong to the VPC specified by `vpcId`. Studio users can create a Workspace in any of the specified subnets.
  final pulumi.Input<List<String>?>? subnetIds,

  /// list of tags to apply to the EMR Cluster. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// The unique access URL of the Amazon EMR Studio.
  final pulumi.Input<String?>? url,

  /// The IAM user role that users and groups assume when logged in to an Amazon EMR Studio. Only specify a User Role when you use Amazon Web Services SSO authentication. The permissions attached to the User Role can be scoped down for each user or group using session policies.
  final pulumi.Input<String?>? userRole,

  /// ID of the VPC to associate with the Studio.
  final pulumi.Input<String?>? vpcId,

  /// The ID of the Amazon EMR Studio Workspace security group. The Workspace security group allows outbound network traffic to resources in the Engine security group, and it must be in the same VPC specified by `vpcId`.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? workspaceSecurityGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'authMode': ?authMode,
      'defaultS3Location': ?defaultS3Location,
      'description': ?description,
      'encryptionKeyArn': ?encryptionKeyArn,
      'engineSecurityGroupId': ?engineSecurityGroupId,
      'idpAuthUrl': ?idpAuthUrl,
      'idpRelayStateParameterName': ?idpRelayStateParameterName,
      'name': ?name,
      'region': ?region,
      'serviceRole': ?serviceRole,
      'subnetIds': ?subnetIds,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'url': ?url,
      'userRole': ?userRole,
      'vpcId': ?vpcId,
      'workspaceSecurityGroupId': ?workspaceSecurityGroupId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      authMode: pulumi.decodeOptionalInput(
        map['authMode'],
        pulumi.decodeString,
      ),
      defaultS3Location: pulumi.decodeOptionalInput(
        map['defaultS3Location'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      encryptionKeyArn: pulumi.decodeOptionalInput(
        map['encryptionKeyArn'],
        pulumi.decodeString,
      ),
      engineSecurityGroupId: pulumi.decodeOptionalInput(
        map['engineSecurityGroupId'],
        pulumi.decodeString,
      ),
      idpAuthUrl: pulumi.decodeOptionalInput(
        map['idpAuthUrl'],
        pulumi.decodeString,
      ),
      idpRelayStateParameterName: pulumi.decodeOptionalInput(
        map['idpRelayStateParameterName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      serviceRole: pulumi.decodeOptionalInput(
        map['serviceRole'],
        pulumi.decodeString,
      ),
      subnetIds: pulumi.decodeOptionalInput(
        map['subnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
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
      userRole: pulumi.decodeOptionalInput(
        map['userRole'],
        pulumi.decodeString,
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
      workspaceSecurityGroupId: pulumi.decodeOptionalInput(
        map['workspaceSecurityGroupId'],
        pulumi.decodeString,
      ),
    );
  }
}
