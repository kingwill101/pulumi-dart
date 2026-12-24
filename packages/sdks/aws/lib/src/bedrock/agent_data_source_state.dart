// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_data_source_data_source_configuration.dart';
import 'agent_data_source_server_side_encryption_configuration.dart';
import 'agent_data_source_timeouts.dart';
import 'agent_data_source_vector_ingestion_configuration.dart';

/// Input properties used for looking up and filtering AgentDataSource resources.
class const AgentDataSourceState({
  /// Data deletion policy for a data source. Valid values: `RETAIN`, `DELETE`.
  final pulumi.Input<String?>? dataDeletionPolicy,

  /// Details about how the data source is stored. See `dataSourceConfiguration` Block for details.
  final pulumi.Input<AgentDataSourceDataSourceConfiguration?>?
  dataSourceConfiguration,

  /// Unique identifier of the data source.
  final pulumi.Input<String?>? dataSourceId,

  /// Description of the data source.
  final pulumi.Input<String?>? description,

  /// Unique identifier of the knowledge base to which the data source belongs.
  final pulumi.Input<String?>? knowledgeBaseId,

  /// Name of the data source.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Details about the configuration of the server-side encryption. See `serverSideEncryptionConfiguration` Block for details.
  final pulumi.Input<AgentDataSourceServerSideEncryptionConfiguration?>?
  serverSideEncryptionConfiguration,
  final pulumi.Input<AgentDataSourceTimeouts?>? timeouts,

  /// Details about how to ingest the documents in the data source. See `vectorIngestionConfiguration` Block for details.
  final pulumi.Input<AgentDataSourceVectorIngestionConfiguration?>?
  vectorIngestionConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataDeletionPolicy': ?dataDeletionPolicy,
      'dataSourceConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentDataSourceDataSourceConfiguration,
            Map<String, dynamic>
          >(dataSourceConfiguration, (value) => value.toMap()),
      'dataSourceId': ?dataSourceId,
      'description': ?description,
      'knowledgeBaseId': ?knowledgeBaseId,
      'name': ?name,
      'region': ?region,
      'serverSideEncryptionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentDataSourceServerSideEncryptionConfiguration,
            Map<String, dynamic>
          >(serverSideEncryptionConfiguration, (value) => value.toMap()),
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            AgentDataSourceTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'vectorIngestionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentDataSourceVectorIngestionConfiguration,
            Map<String, dynamic>
          >(vectorIngestionConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataDeletionPolicy: pulumi.decodeOptionalInput(
        map['dataDeletionPolicy'],
        pulumi.decodeString,
      ),
      dataSourceConfiguration: pulumi.decodeOptionalObjectInput(
        map['dataSourceConfiguration'],
        AgentDataSourceDataSourceConfiguration.fromMap,
      ),
      dataSourceId: pulumi.decodeOptionalInput(
        map['dataSourceId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      knowledgeBaseId: pulumi.decodeOptionalInput(
        map['knowledgeBaseId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      serverSideEncryptionConfiguration: pulumi.decodeOptionalObjectInput(
        map['serverSideEncryptionConfiguration'],
        AgentDataSourceServerSideEncryptionConfiguration.fromMap,
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        AgentDataSourceTimeouts.fromMap,
      ),
      vectorIngestionConfiguration: pulumi.decodeOptionalObjectInput(
        map['vectorIngestionConfiguration'],
        AgentDataSourceVectorIngestionConfiguration.fromMap,
      ),
    );
  }
}
