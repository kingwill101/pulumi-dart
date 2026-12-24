// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of awsOrganizationsOrganization
class AwsOrganizationsOrganizationPropertiesResponse {
  /// The Amazon Resource Name (ARN) of an organization.
  final pulumi.Input<String?>? arn;

  /// Specifies the feature set supported by the new organization. Each feature set supports different levels of functionality.
  final pulumi.Input<String?>? featureSet;

  /// The unique identifier (ID) of an organization.
  final pulumi.Input<String?>? id;

  /// The Amazon Resource Name (ARN) of the account that is designated as the management account for the organization.
  final pulumi.Input<String?>? managementAccountArn;

  /// The email address that is associated with the AWS account that is designated as the management account for the organization.
  final pulumi.Input<String?>? managementAccountEmail;

  /// The unique identifier (ID) of the management account of an organization.
  final pulumi.Input<String?>? managementAccountId;

  /// The unique identifier (ID) for the root.
  final pulumi.Input<String?>? rootId;

  /// Creates a new [AwsOrganizationsOrganizationPropertiesResponse].
  /// [arn] The Amazon Resource Name (ARN) of an organization.
  /// [featureSet] Specifies the feature set supported by the new organization. Each feature set supports different levels of functionality.
  /// [id] The unique identifier (ID) of an organization.
  /// [managementAccountArn] The Amazon Resource Name (ARN) of the account that is designated as the management account for the organization.
  /// [managementAccountEmail] The email address that is associated with the AWS account that is designated as the management account for the organization.
  /// [managementAccountId] The unique identifier (ID) of the management account of an organization.
  /// [rootId] The unique identifier (ID) for the root.
  new({
    this.arn,
    pulumi.Input<String?>? featureSet,
    this.id,
    this.managementAccountArn,
    this.managementAccountEmail,
    this.managementAccountId,
    this.rootId,
  }) : featureSet = featureSet ?? pulumi.Input.fromValue('ALL');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'featureSet': ?featureSet,
      'id': ?id,
      'managementAccountArn': ?managementAccountArn,
      'managementAccountEmail': ?managementAccountEmail,
      'managementAccountId': ?managementAccountId,
      'rootId': ?rootId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      featureSet: pulumi.decodeOptionalInput(
        map['featureSet'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      managementAccountArn: pulumi.decodeOptionalInput(
        map['managementAccountArn'],
        pulumi.decodeString,
      ),
      managementAccountEmail: pulumi.decodeOptionalInput(
        map['managementAccountEmail'],
        pulumi.decodeString,
      ),
      managementAccountId: pulumi.decodeOptionalInput(
        map['managementAccountId'],
        pulumi.decodeString,
      ),
      rootId: pulumi.decodeOptionalInput(map['rootId'], pulumi.decodeString),
    );
  }
}
