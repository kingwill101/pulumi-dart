// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_application_configuration_sql_application_configuration_reference_data_source_reference_schema.dart';
import 'application_application_configuration_sql_application_configuration_reference_data_source_s3_reference_data_source.dart';

class const ApplicationApplicationConfigurationSqlApplicationConfigurationReferenceDataSource({
  /// Identifier of the reference data source.
  final pulumi.Input<String?>? referenceId,

  /// Format of the data in the streaming source, and how each data element maps to corresponding columns created in the in-application stream. See `referenceSchema` Block below.
  required final pulumi.Input<
    ApplicationApplicationConfigurationSqlApplicationConfigurationReferenceDataSourceReferenceSchema
  >
  referenceSchema,

  /// S3 bucket and object that contains the reference data. See `s3ReferenceDataSource` Block below.
  required final pulumi.Input<
    ApplicationApplicationConfigurationSqlApplicationConfigurationReferenceDataSourceS3ReferenceDataSource
  >
  s3ReferenceDataSource,

  /// Name of the in-application table to create.
  required final pulumi.Input<String> tableName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'referenceId': ?referenceId,
      'referenceSchema':
          pulumi.Input.mapInputValue<
            ApplicationApplicationConfigurationSqlApplicationConfigurationReferenceDataSourceReferenceSchema,
            Map<String, dynamic>
          >(referenceSchema, (value) => value.toMap()),
      's3ReferenceDataSource':
          pulumi.Input.mapInputValue<
            ApplicationApplicationConfigurationSqlApplicationConfigurationReferenceDataSourceS3ReferenceDataSource,
            Map<String, dynamic>
          >(s3ReferenceDataSource, (value) => value.toMap()),
      'tableName': tableName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      referenceId: pulumi.decodeOptionalInput(
        map['referenceId'],
        pulumi.decodeString,
      ),
      referenceSchema: pulumi.decodeObjectInput(
        map['referenceSchema'],
        ApplicationApplicationConfigurationSqlApplicationConfigurationReferenceDataSourceReferenceSchema
            .fromMap,
      ),
      s3ReferenceDataSource: pulumi.decodeObjectInput(
        map['s3ReferenceDataSource'],
        ApplicationApplicationConfigurationSqlApplicationConfigurationReferenceDataSourceS3ReferenceDataSource
            .fromMap,
      ),
      tableName: pulumi.decodeInput(map['tableName'], pulumi.decodeString),
    );
  }
}
