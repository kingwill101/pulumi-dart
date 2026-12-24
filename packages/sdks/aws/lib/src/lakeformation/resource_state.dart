// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Resource resources.
class const ResourceState({
  /// ARN of the resource.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? arn,

  /// Flag to enable AWS Lake Formation hybrid access permission mode.
  final pulumi.Input<bool?>? hybridAccessEnabled,

  /// Date and time the resource was last modified in [RFC 3339 format](https://tools.ietf.org/html/rfc3339#section-5.8).
  final pulumi.Input<String?>? lastModified,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Role that has read/write access to the resource.
  final pulumi.Input<String?>? roleArn,

  /// Designates an AWS Identity and Access Management (IAM) service-linked role by registering this role with the Data Catalog.
  final pulumi.Input<bool?>? useServiceLinkedRole,

  /// Whether or not the resource is a federated resource. Set to true when registering AWS Glue connections for federated catalog functionality.
  final pulumi.Input<bool?>? withFederation,

  /// Boolean to grant the calling principal the permissions to perform all supported Lake Formation operations on the registered data location.
  ///
  /// &gt; **NOTE:** AWS does not support registering an S3 location with an IAM role and subsequently updating the S3 location registration to a service-linked role.
  final pulumi.Input<bool?>? withPrivilegedAccess,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'hybridAccessEnabled': ?hybridAccessEnabled,
      'lastModified': ?lastModified,
      'region': ?region,
      'roleArn': ?roleArn,
      'useServiceLinkedRole': ?useServiceLinkedRole,
      'withFederation': ?withFederation,
      'withPrivilegedAccess': ?withPrivilegedAccess,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      hybridAccessEnabled: pulumi.decodeOptionalInput(
        map['hybridAccessEnabled'],
        pulumi.decodeBool,
      ),
      lastModified: pulumi.decodeOptionalInput(
        map['lastModified'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
      useServiceLinkedRole: pulumi.decodeOptionalInput(
        map['useServiceLinkedRole'],
        pulumi.decodeBool,
      ),
      withFederation: pulumi.decodeOptionalInput(
        map['withFederation'],
        pulumi.decodeBool,
      ),
      withPrivilegedAccess: pulumi.decodeOptionalInput(
        map['withPrivilegedAccess'],
        pulumi.decodeBool,
      ),
    );
  }
}
