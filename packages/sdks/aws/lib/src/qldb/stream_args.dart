// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_kinesis_configuration.dart';

/// {@template pulumi_qldb_stream_stream_args_doc}
/// The set of arguments for Stream.
/// {@endtemplate}
/// {@macro pulumi_qldb_stream_stream_args_doc}
class const StreamArgs({
  /// Exclusive date and time that specifies when the stream ends. If you don't define this parameter, the stream runs indefinitely until you cancel it. It must be in ISO 8601 date and time format and in Universal Coordinated Time (UTC). For example: `"2019-06-13T21:36:34Z"`.
  final pulumi.Input<String?>? exclusiveEndTime,

  /// Inclusive start date and time from which to start streaming journal data. This parameter must be in ISO 8601 date and time format and in Universal Coordinated Time (UTC). For example: `"2019-06-13T21:36:34Z"`.  This cannot be in the future and must be before `exclusiveEndTime`.  If you provide a value that is before the ledger's `CreationDateTime`, QLDB effectively defaults it to the ledger's `CreationDateTime`.
  required final pulumi.Input<String> inclusiveStartTime,

  /// Configuration settings of the Kinesis Data Streams destination for your stream request. Documented below.
  required final pulumi.Input<StreamKinesisConfiguration> kinesisConfiguration,

  /// Name of the QLDB ledger.
  required final pulumi.Input<String> ledgerName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the IAM role that grants QLDB permissions for a journal stream to write data records to a Kinesis Data Streams resource.
  required final pulumi.Input<String> roleArn,

  /// Name that you want to assign to the QLDB journal stream. User-defined names can help identify and indicate the purpose of a stream.  Your stream name must be unique among other active streams for a given ledger. Stream names have the same naming constraints as ledger names, as defined in the [Amazon QLDB Developer Guide](https://docs.aws.amazon.com/qldb/latest/developerguide/limits.html#limits.naming).
  required final pulumi.Input<String> streamName,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exclusiveEndTime': ?exclusiveEndTime,
      'inclusiveStartTime': inclusiveStartTime,
      'kinesisConfiguration':
          pulumi.Input.mapInputValue<
            StreamKinesisConfiguration,
            Map<String, dynamic>
          >(kinesisConfiguration, (value) => value.toMap()),
      'ledgerName': ledgerName,
      'region': ?region,
      'roleArn': roleArn,
      'streamName': streamName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exclusiveEndTime: pulumi.decodeOptionalInput(
        map['exclusiveEndTime'],
        pulumi.decodeString,
      ),
      inclusiveStartTime: pulumi.decodeInput(
        map['inclusiveStartTime'],
        pulumi.decodeString,
      ),
      kinesisConfiguration: pulumi.decodeObjectInput(
        map['kinesisConfiguration'],
        StreamKinesisConfiguration.fromMap,
      ),
      ledgerName: pulumi.decodeInput(map['ledgerName'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
      streamName: pulumi.decodeInput(map['streamName'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
