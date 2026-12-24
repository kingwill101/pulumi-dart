// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tag_response.dart';

/// Definition of awsOrganizationsAccount
class AwsOrganizationsAccountPropertiesResponse {
  /// If the account was created successfully, the unique identifier (ID) of the new account.
  final pulumi.Input<String?>? accountId;

  /// The friendly name of the member account.
  final pulumi.Input<String?>? accountName;

  /// The Amazon Resource Name (ARN) of the account.
  final pulumi.Input<String?>? arn;

  /// The email address of the owner to assign to the new member account.
  final pulumi.Input<String?>? email;

  /// The method by which the account joined the organization.
  final pulumi.Input<String?>? joinedMethod;

  /// The date the account became a part of the organization.
  final pulumi.Input<String?>? joinedTimestamp;

  /// List of parent nodes for the member account. Currently only one parent at a time is supported. Default is root.
  final pulumi.Input<List<String>?>? parentIds;

  /// The name of an IAM role that AWS Organizations automatically preconfigures in the new member account. Default name is OrganizationAccountAccessRole if not specified.
  final pulumi.Input<String?>? roleName;

  /// The status of the account in the organization.
  final pulumi.Input<String?>? status;

  /// A list of tags that you want to attach to the newly created account. For each tag in the list, you must specify both a tag key and a value.
  final pulumi.Input<List<TagResponse>?>? tags;

  /// Creates a new [AwsOrganizationsAccountPropertiesResponse].
  /// [accountId] If the account was created successfully, the unique identifier (ID) of the new account.
  /// [accountName] The friendly name of the member account.
  /// [arn] The Amazon Resource Name (ARN) of the account.
  /// [email] The email address of the owner to assign to the new member account.
  /// [joinedMethod] The method by which the account joined the organization.
  /// [joinedTimestamp] The date the account became a part of the organization.
  /// [parentIds] List of parent nodes for the member account. Currently only one parent at a time is supported. Default is root.
  /// [roleName] The name of an IAM role that AWS Organizations automatically preconfigures in the new member account. Default name is OrganizationAccountAccessRole if not specified.
  /// [status] The status of the account in the organization.
  /// [tags] A list of tags that you want to attach to the newly created account. For each tag in the list, you must specify both a tag key and a value.
  new({
    this.accountId,
    this.accountName,
    this.arn,
    this.email,
    this.joinedMethod,
    this.joinedTimestamp,
    this.parentIds,
    pulumi.Input<String?>? roleName,
    this.status,
    this.tags,
  }) : roleName =
           roleName ?? pulumi.Input.fromValue('OrganizationAccountAccessRole');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'accountName': ?accountName,
      'arn': ?arn,
      'email': ?email,
      'joinedMethod': ?joinedMethod,
      'joinedTimestamp': ?joinedTimestamp,
      'parentIds': ?parentIds,
      'roleName': ?roleName,
      'status': ?status,
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            List<TagResponse>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) =>
                pulumi.Input.encodeList<TagResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      accountName: pulumi.decodeOptionalInput(
        map['accountName'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      email: pulumi.decodeOptionalInput(map['email'], pulumi.decodeString),
      joinedMethod: pulumi.decodeOptionalInput(
        map['joinedMethod'],
        pulumi.decodeString,
      ),
      joinedTimestamp: pulumi.decodeOptionalInput(
        map['joinedTimestamp'],
        pulumi.decodeString,
      ),
      parentIds: pulumi.decodeOptionalInput(
        map['parentIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      roleName: pulumi.decodeOptionalInput(
        map['roleName'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeObjectList(value, TagResponse.fromMap),
      ),
    );
  }
}
