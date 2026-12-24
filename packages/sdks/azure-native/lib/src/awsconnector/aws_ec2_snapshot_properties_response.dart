// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'snapshot_state_enum_value_response.dart';
import 'ssetype_enum_value_response.dart';
import 'storage_tier_enum_value_response.dart';
import 'tag_response.dart';

/// Definition of awsEc2Snapshot
class const AwsEc2SnapshotPropertiesResponse({
  /// &lt;p&gt;The data encryption key identifier for the snapshot. This value is a unique identifier that corresponds to the data encryption key that was used to encrypt the original volume or snapshot copy. Because data encryption keys are inherited by volumes created from snapshots, and vice versa, if snapshots share the same data encryption key identifier, then they belong to the same volume/snapshot lineage. This parameter is only returned by &lt;a&gt;DescribeSnapshots&lt;/a&gt;.&lt;/p&gt;
  final pulumi.Input<String?>? dataEncryptionKeyId,

  /// &lt;p&gt;The description for the snapshot.&lt;/p&gt;
  final pulumi.Input<String?>? description,

  /// &lt;p&gt;Indicates whether the snapshot is encrypted.&lt;/p&gt;
  final pulumi.Input<bool?>? encrypted,

  /// &lt;p&gt;The Amazon Resource Name (ARN) of the Key Management Service (KMS) KMS key that was used to protect the volume encryption key for the parent volume.&lt;/p&gt;
  final pulumi.Input<String?>? kmsKeyId,

  /// &lt;p&gt;The ARN of the Outpost on which the snapshot is stored. For more information, see &lt;a href='https://docs.aws.amazon.com/ebs/latest/userguide/snapshots-outposts.html'&gt;Amazon EBS local snapshots on Outposts&lt;/a&gt; in the &lt;i&gt;Amazon EBS User Guide&lt;/i&gt;.&lt;/p&gt;
  final pulumi.Input<String?>? outpostArn,

  /// &lt;p&gt;The Amazon Web Services owner alias, from an Amazon-maintained list (&lt;code&gt;amazon&lt;/code&gt;). This is not the user-configured Amazon Web Services account alias set using the IAM console.&lt;/p&gt;
  final pulumi.Input<String?>? ownerAlias,

  /// &lt;p&gt;The ID of the Amazon Web Services account that owns the EBS snapshot.&lt;/p&gt;
  final pulumi.Input<String?>? ownerId,

  /// &lt;p&gt;The progress of the snapshot, as a percentage.&lt;/p&gt;
  final pulumi.Input<String?>? progress,

  /// &lt;p&gt;Only for archived snapshots that are temporarily restored. Indicates the date and time when a temporarily restored snapshot will be automatically re-archived.&lt;/p&gt;
  final pulumi.Input<String?>? restoreExpiryTime,

  /// &lt;p&gt;The ID of the snapshot. Each snapshot receives a unique identifier when it is created.&lt;/p&gt;
  final pulumi.Input<String?>? snapshotId,

  /// &lt;p&gt;Reserved for future use.&lt;/p&gt;
  final pulumi.Input<SSETypeEnumValueResponse?>? sseType,

  /// &lt;p&gt;The time stamp when the snapshot was initiated.&lt;/p&gt;
  final pulumi.Input<String?>? startTime,

  /// &lt;p&gt;The snapshot state.&lt;/p&gt;
  final pulumi.Input<SnapshotStateEnumValueResponse?>? state,

  /// &lt;p&gt;Encrypted Amazon EBS snapshots are copied asynchronously. If a snapshot copy operation fails (for example, if the proper Key Management Service (KMS) permissions are not obtained) this field displays error state details to help you diagnose why the error occurred. This parameter is only returned by &lt;a&gt;DescribeSnapshots&lt;/a&gt;.&lt;/p&gt;
  final pulumi.Input<String?>? stateMessage,

  /// &lt;p&gt;The storage tier in which the snapshot is stored. &lt;code&gt;standard&lt;/code&gt; indicates that the snapshot is stored in the standard snapshot storage tier and that it is ready for use. &lt;code&gt;archive&lt;/code&gt; indicates that the snapshot is currently archived and that it must be restored before it can be used.&lt;/p&gt;
  final pulumi.Input<StorageTierEnumValueResponse?>? storageTier,

  /// &lt;p&gt;Any tags assigned to the snapshot.&lt;/p&gt;
  final pulumi.Input<List<TagResponse>?>? tags,

  /// &lt;p&gt;The ID of the volume that was used to create the snapshot. Snapshots created by the &lt;a&gt;CopySnapshot&lt;/a&gt; action have an arbitrary volume ID that should not be used for any purpose.&lt;/p&gt;
  final pulumi.Input<String?>? volumeId,

  /// &lt;p&gt;The size of the volume, in GiB.&lt;/p&gt;
  final pulumi.Input<int?>? volumeSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataEncryptionKeyId': ?dataEncryptionKeyId,
      'description': ?description,
      'encrypted': ?encrypted,
      'kmsKeyId': ?kmsKeyId,
      'outpostArn': ?outpostArn,
      'ownerAlias': ?ownerAlias,
      'ownerId': ?ownerId,
      'progress': ?progress,
      'restoreExpiryTime': ?restoreExpiryTime,
      'snapshotId': ?snapshotId,
      'sseType':
          ?pulumi.Input.mapOptionalInputValue<
            SSETypeEnumValueResponse,
            Map<String, dynamic>
          >(sseType, (value) => value.toMap()),
      'startTime': ?startTime,
      'state':
          ?pulumi.Input.mapOptionalInputValue<
            SnapshotStateEnumValueResponse,
            Map<String, dynamic>
          >(state, (value) => value.toMap()),
      'stateMessage': ?stateMessage,
      'storageTier':
          ?pulumi.Input.mapOptionalInputValue<
            StorageTierEnumValueResponse,
            Map<String, dynamic>
          >(storageTier, (value) => value.toMap()),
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
      'volumeId': ?volumeId,
      'volumeSize': ?volumeSize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataEncryptionKeyId: pulumi.decodeOptionalInput(
        map['dataEncryptionKeyId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      encrypted: pulumi.decodeOptionalInput(
        map['encrypted'],
        pulumi.decodeBool,
      ),
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      outpostArn: pulumi.decodeOptionalInput(
        map['outpostArn'],
        pulumi.decodeString,
      ),
      ownerAlias: pulumi.decodeOptionalInput(
        map['ownerAlias'],
        pulumi.decodeString,
      ),
      ownerId: pulumi.decodeOptionalInput(map['ownerId'], pulumi.decodeString),
      progress: pulumi.decodeOptionalInput(
        map['progress'],
        pulumi.decodeString,
      ),
      restoreExpiryTime: pulumi.decodeOptionalInput(
        map['restoreExpiryTime'],
        pulumi.decodeString,
      ),
      snapshotId: pulumi.decodeOptionalInput(
        map['snapshotId'],
        pulumi.decodeString,
      ),
      sseType: pulumi.decodeOptionalObjectInput(
        map['sseType'],
        SSETypeEnumValueResponse.fromMap,
      ),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalObjectInput(
        map['state'],
        SnapshotStateEnumValueResponse.fromMap,
      ),
      stateMessage: pulumi.decodeOptionalInput(
        map['stateMessage'],
        pulumi.decodeString,
      ),
      storageTier: pulumi.decodeOptionalObjectInput(
        map['storageTier'],
        StorageTierEnumValueResponse.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeObjectList(value, TagResponse.fromMap),
      ),
      volumeId: pulumi.decodeOptionalInput(
        map['volumeId'],
        pulumi.decodeString,
      ),
      volumeSize: pulumi.decodeOptionalInput(
        map['volumeSize'],
        pulumi.decodeInt,
      ),
    );
  }
}
