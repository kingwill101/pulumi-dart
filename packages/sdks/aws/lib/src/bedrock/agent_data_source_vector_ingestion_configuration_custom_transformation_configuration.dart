// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_data_source_vector_ingestion_configuration_custom_transformation_configuration_intermediate_storage.dart';
import 'agent_data_source_vector_ingestion_configuration_custom_transformation_configuration_transformation.dart';

class const AgentDataSourceVectorIngestionConfigurationCustomTransformationConfiguration({
  /// Intermediate storage for custom transformation. See `intermediateStorage` Block for details.
  final pulumi.Input<
    AgentDataSourceVectorIngestionConfigurationCustomTransformationConfigurationIntermediateStorage?
  >?
  intermediateStorage,

  /// Custom processing step for documents moving through the data source ingestion pipeline. See `transformation` Block for details.
  final pulumi.Input<
    AgentDataSourceVectorIngestionConfigurationCustomTransformationConfigurationTransformation?
  >?
  transformation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'intermediateStorage':
          ?pulumi.Input.mapOptionalInputValue<
            AgentDataSourceVectorIngestionConfigurationCustomTransformationConfigurationIntermediateStorage,
            Map<String, dynamic>
          >(intermediateStorage, (value) => value.toMap()),
      'transformation':
          ?pulumi.Input.mapOptionalInputValue<
            AgentDataSourceVectorIngestionConfigurationCustomTransformationConfigurationTransformation,
            Map<String, dynamic>
          >(transformation, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      intermediateStorage: pulumi.decodeOptionalObjectInput(
        map['intermediateStorage'],
        AgentDataSourceVectorIngestionConfigurationCustomTransformationConfigurationIntermediateStorage
            .fromMap,
      ),
      transformation: pulumi.decodeOptionalObjectInput(
        map['transformation'],
        AgentDataSourceVectorIngestionConfigurationCustomTransformationConfigurationTransformation
            .fromMap,
      ),
    );
  }
}
