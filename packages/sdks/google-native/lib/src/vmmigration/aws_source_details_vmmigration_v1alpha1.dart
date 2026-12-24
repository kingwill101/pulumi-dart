// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_key_credentials_vmmigration_v1alpha1.dart';
import 'tag_vmmigration_v1alpha1.dart';

/// AwsSourceDetails message describes a specific source details for the AWS source type.
class const AwsSourceDetailsVmmigrationV1alpha1({
  /// AWS Credentials using access key id and secret.
  final pulumi.Input<AccessKeyCredentialsVmmigrationV1alpha1?>? accessKeyCreds,

  /// Immutable. The AWS region that the source VMs will be migrated from.
  final pulumi.Input<String?>? awsRegion,

  /// AWS security group names to limit the scope of the source inventory.
  final pulumi.Input<List<String>?>? inventorySecurityGroupNames,

  /// AWS resource tags to limit the scope of the source inventory.
  final pulumi.Input<List<TagVmmigrationV1alpha1>?>? inventoryTagList,

  /// User specified tags to add to every M2VM generated resource in AWS. These tags will be set in addition to the default tags that are set as part of the migration process. The tags must not begin with the reserved prefix `m2vm`.
  final pulumi.Input<Map<String, String>?>? migrationResourcesUserTags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessKeyCreds':
          ?pulumi.Input.mapOptionalInputValue<
            AccessKeyCredentialsVmmigrationV1alpha1,
            Map<String, dynamic>
          >(accessKeyCreds, (value) => value.toMap()),
      'awsRegion': ?awsRegion,
      'inventorySecurityGroupNames': ?inventorySecurityGroupNames,
      'inventoryTagList':
          ?pulumi.Input.mapOptionalInputValue<
            List<TagVmmigrationV1alpha1>,
            List<Map<String, dynamic>>
          >(
            inventoryTagList,
            (value) =>
                pulumi.Input.encodeList<
                  TagVmmigrationV1alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'migrationResourcesUserTags': ?migrationResourcesUserTags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessKeyCreds: pulumi.decodeOptionalObjectInput(
        map['accessKeyCreds'],
        AccessKeyCredentialsVmmigrationV1alpha1.fromMap,
      ),
      awsRegion: pulumi.decodeOptionalInput(
        map['awsRegion'],
        pulumi.decodeString,
      ),
      inventorySecurityGroupNames: pulumi.decodeOptionalInput(
        map['inventorySecurityGroupNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      inventoryTagList: pulumi.decodeOptionalInput(
        map['inventoryTagList'],
        (value) =>
            pulumi.decodeObjectList(value, TagVmmigrationV1alpha1.fromMap),
      ),
      migrationResourcesUserTags: pulumi.decodeOptionalInput(
        map['migrationResourcesUserTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
