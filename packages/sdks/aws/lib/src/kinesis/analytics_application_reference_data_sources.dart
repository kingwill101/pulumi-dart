// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'analytics_application_reference_data_sources_s3.dart';
import 'analytics_application_reference_data_sources_schema.dart';

class const AnalyticsApplicationReferenceDataSources({
  /// ARN of the Kinesis Analytics Application.
  final pulumi.Input<String?>? id,

  /// S3 configuration for the reference data source. See `reference_data_sources.s3` Block below for details.
  required final pulumi.Input<AnalyticsApplicationReferenceDataSourcesS3> s3,

  /// Schema format of the data in the streaming source. See `reference_data_sources.schema` Block below for details.
  required final pulumi.Input<AnalyticsApplicationReferenceDataSourcesSchema>
  schema,

  /// In-application Table Name.
  required final pulumi.Input<String> tableName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      's3':
          pulumi.Input.mapInputValue<
            AnalyticsApplicationReferenceDataSourcesS3,
            Map<String, dynamic>
          >(s3, (value) => value.toMap()),
      'schema':
          pulumi.Input.mapInputValue<
            AnalyticsApplicationReferenceDataSourcesSchema,
            Map<String, dynamic>
          >(schema, (value) => value.toMap()),
      'tableName': tableName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      s3: pulumi.decodeObjectInput(
        map['s3'],
        AnalyticsApplicationReferenceDataSourcesS3.fromMap,
      ),
      schema: pulumi.decodeObjectInput(
        map['schema'],
        AnalyticsApplicationReferenceDataSourcesSchema.fromMap,
      ),
      tableName: pulumi.decodeInput(map['tableName'], pulumi.decodeString),
    );
  }
}
