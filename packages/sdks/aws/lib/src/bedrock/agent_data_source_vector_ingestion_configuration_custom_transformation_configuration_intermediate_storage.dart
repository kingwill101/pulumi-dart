// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_data_source_vector_ingestion_configuration_custom_transformation_configuration_intermediate_storage_s3_location.dart';

class const AgentDataSourceVectorIngestionConfigurationCustomTransformationConfigurationIntermediateStorage({
  /// Configuration block for intermediate S3 storage. See `s3Location` Block for details.
  final pulumi.Input<
    AgentDataSourceVectorIngestionConfigurationCustomTransformationConfigurationIntermediateStorageS3Location?
  >?
  s3Location,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      's3Location':
          ?pulumi.Input.mapOptionalInputValue<
            AgentDataSourceVectorIngestionConfigurationCustomTransformationConfigurationIntermediateStorageS3Location,
            Map<String, dynamic>
          >(s3Location, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      s3Location: pulumi.decodeOptionalObjectInput(
        map['s3Location'],
        AgentDataSourceVectorIngestionConfigurationCustomTransformationConfigurationIntermediateStorageS3Location
            .fromMap,
      ),
    );
  }
}
