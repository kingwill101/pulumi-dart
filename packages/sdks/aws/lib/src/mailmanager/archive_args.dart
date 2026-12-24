// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'archive_retention.dart';

/// {@template pulumi_mailmanager_archive_archive_args_doc}
/// The set of arguments for Archive.
/// {@endtemplate}
/// {@macro pulumi_mailmanager_archive_archive_args_doc}
class const ArchiveArgs({
  /// ARN of the KMS key used to encrypt the archive.
  final pulumi.Input<String?>? kmsKeyArn,

  /// Name of the archive.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Retention policy for the archive. See `retention` Block.
  final pulumi.Input<ArchiveRetention?>? retention,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kmsKeyArn': ?kmsKeyArn,
      'name': ?name,
      'region': ?region,
      'retention':
          ?pulumi.Input.mapOptionalInputValue<
            ArchiveRetention,
            Map<String, dynamic>
          >(retention, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kmsKeyArn: pulumi.decodeOptionalInput(
        map['kmsKeyArn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      retention: pulumi.decodeOptionalObjectInput(
        map['retention'],
        ArchiveRetention.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
