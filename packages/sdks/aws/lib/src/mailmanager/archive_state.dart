// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'archive_retention.dart';
import 'archive_retention_actual.dart';

/// Input properties used for looking up and filtering Archive resources.
class const ArchiveState({
  /// ARN of the archive.
  final pulumi.Input<String?>? arn,

  /// Timestamp of when the archive was created.
  final pulumi.Input<String?>? createdTimestamp,

  /// ARN of the KMS key used to encrypt the archive.
  final pulumi.Input<String?>? kmsKeyArn,

  /// Timestamp of when the archive was updated.
  final pulumi.Input<String?>? lastUpdatedTimestamp,

  /// Name of the archive.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Retention policy for the archive. See `retention` Block.
  final pulumi.Input<ArchiveRetention?>? retention,

  /// Effective retention policy for the archive, including the default (`SIX_MONTHS`) when no `retention` block is configured. See `retentionActual` Block below.
  final pulumi.Input<List<ArchiveRetentionActual>?>? retentionActuals,

  /// Current state of the archive. Always set to `ACTIVE` and will only be set to `PENDING_DELETION` when the archive is deleted.
  final pulumi.Input<String?>? state,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'createdTimestamp': ?createdTimestamp,
      'kmsKeyArn': ?kmsKeyArn,
      'lastUpdatedTimestamp': ?lastUpdatedTimestamp,
      'name': ?name,
      'region': ?region,
      'retention':
          ?pulumi.Input.mapOptionalInputValue<
            ArchiveRetention,
            Map<String, dynamic>
          >(retention, (value) => value.toMap()),
      'retentionActuals':
          ?pulumi.Input.mapOptionalInputValue<
            List<ArchiveRetentionActual>,
            List<Map<String, dynamic>>
          >(
            retentionActuals,
            (value) =>
                pulumi.Input.encodeList<
                  ArchiveRetentionActual,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'state': ?state,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      createdTimestamp: pulumi.decodeOptionalInput(
        map['createdTimestamp'],
        pulumi.decodeString,
      ),
      kmsKeyArn: pulumi.decodeOptionalInput(
        map['kmsKeyArn'],
        pulumi.decodeString,
      ),
      lastUpdatedTimestamp: pulumi.decodeOptionalInput(
        map['lastUpdatedTimestamp'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      retention: pulumi.decodeOptionalObjectInput(
        map['retention'],
        ArchiveRetention.fromMap,
      ),
      retentionActuals: pulumi.decodeOptionalInput(
        map['retentionActuals'],
        (value) =>
            pulumi.decodeObjectList(value, ArchiveRetentionActual.fromMap),
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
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
