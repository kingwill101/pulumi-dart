// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_key_credentials_response.dart';
import 'status_response.dart';
import 'tag_response.dart';

/// AwsSourceDetails message describes a specific source details for the AWS source type.
class const AwsSourceDetailsResponse({
  /// AWS Credentials using access key id and secret.
  required final pulumi.Input<AccessKeyCredentialsResponse> accessKeyCreds,

  /// Immutable. The AWS region that the source VMs will be migrated from.
  required final pulumi.Input<String> awsRegion,

  /// Provides details on the state of the Source in case of an error.
  required final pulumi.Input<StatusResponse> error,

  /// AWS security group names to limit the scope of the source inventory.
  required final pulumi.Input<List<String>> inventorySecurityGroupNames,

  /// AWS resource tags to limit the scope of the source inventory.
  required final pulumi.Input<List<TagResponse>> inventoryTagList,

  /// User specified tags to add to every M2VM generated resource in AWS. These tags will be set in addition to the default tags that are set as part of the migration process. The tags must not begin with the reserved prefix `m2vm`.
  required final pulumi.Input<Map<String, String>> migrationResourcesUserTags,

  /// The source's public IP. All communication initiated by this source will originate from this IP.
  required final pulumi.Input<String> publicIp,

  /// State of the source as determined by the health check.
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessKeyCreds':
          pulumi.Input.mapInputValue<
            AccessKeyCredentialsResponse,
            Map<String, dynamic>
          >(accessKeyCreds, (value) => value.toMap()),
      'awsRegion': awsRegion,
      'error': pulumi.Input.mapInputValue<StatusResponse, Map<String, dynamic>>(
        error,
        (value) => value.toMap(),
      ),
      'inventorySecurityGroupNames': inventorySecurityGroupNames,
      'inventoryTagList':
          pulumi.Input.mapInputValue<
            List<TagResponse>,
            List<Map<String, dynamic>>
          >(
            inventoryTagList,
            (value) =>
                pulumi.Input.encodeList<TagResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'migrationResourcesUserTags': migrationResourcesUserTags,
      'publicIp': publicIp,
      'state': state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessKeyCreds: pulumi.decodeObjectInput(
        map['accessKeyCreds'],
        AccessKeyCredentialsResponse.fromMap,
      ),
      awsRegion: pulumi.decodeInput(map['awsRegion'], pulumi.decodeString),
      error: pulumi.decodeObjectInput(map['error'], StatusResponse.fromMap),
      inventorySecurityGroupNames: pulumi.decodeInput(
        map['inventorySecurityGroupNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      inventoryTagList: pulumi.decodeInput(
        map['inventoryTagList'],
        (value) => pulumi.decodeObjectList(value, TagResponse.fromMap),
      ),
      migrationResourcesUserTags: pulumi.decodeInput(
        map['migrationResourcesUserTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      publicIp: pulumi.decodeInput(map['publicIp'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}
