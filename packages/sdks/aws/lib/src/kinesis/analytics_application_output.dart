// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'analytics_application_output_kinesis_firehose.dart';
import 'analytics_application_output_kinesis_stream.dart';
import 'analytics_application_output_lambda.dart';
import 'analytics_application_output_schema.dart';

class const AnalyticsApplicationOutput({
  /// ARN of the Kinesis Analytics Application.
  final pulumi.Input<String?>? id,

  /// Kinesis Firehose configuration for the destination stream. Conflicts with `kinesisStream`. See `outputs.kinesis_firehose` Block below for details.
  final pulumi.Input<AnalyticsApplicationOutputKinesisFirehose?>?
  kinesisFirehose,

  /// Kinesis Stream configuration for the destination stream. Conflicts with `kinesisFirehose`. See `outputs.kinesis_stream` Block below for details.
  final pulumi.Input<AnalyticsApplicationOutputKinesisStream?>? kinesisStream,

  /// Lambda function destination. See `outputs.lambda` Block below for details.
  final pulumi.Input<AnalyticsApplicationOutputLambda?>? lambda,

  /// Name of the in-application stream.
  required final pulumi.Input<String> name,

  /// Schema format of the data written to the destination. See `outputs.schema` Block below for details.
  required final pulumi.Input<AnalyticsApplicationOutputSchema> schema,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'kinesisFirehose':
          ?pulumi.Input.mapOptionalInputValue<
            AnalyticsApplicationOutputKinesisFirehose,
            Map<String, dynamic>
          >(kinesisFirehose, (value) => value.toMap()),
      'kinesisStream':
          ?pulumi.Input.mapOptionalInputValue<
            AnalyticsApplicationOutputKinesisStream,
            Map<String, dynamic>
          >(kinesisStream, (value) => value.toMap()),
      'lambda':
          ?pulumi.Input.mapOptionalInputValue<
            AnalyticsApplicationOutputLambda,
            Map<String, dynamic>
          >(lambda, (value) => value.toMap()),
      'name': name,
      'schema':
          pulumi.Input.mapInputValue<
            AnalyticsApplicationOutputSchema,
            Map<String, dynamic>
          >(schema, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      kinesisFirehose: pulumi.decodeOptionalObjectInput(
        map['kinesisFirehose'],
        AnalyticsApplicationOutputKinesisFirehose.fromMap,
      ),
      kinesisStream: pulumi.decodeOptionalObjectInput(
        map['kinesisStream'],
        AnalyticsApplicationOutputKinesisStream.fromMap,
      ),
      lambda: pulumi.decodeOptionalObjectInput(
        map['lambda'],
        AnalyticsApplicationOutputLambda.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      schema: pulumi.decodeObjectInput(
        map['schema'],
        AnalyticsApplicationOutputSchema.fromMap,
      ),
    );
  }
}
