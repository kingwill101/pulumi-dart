import 'package:pulumi/pulumi.dart' as pulumi;

/// The partner connector type.
enum PartnerConnectorType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  kafkaAzureBlobStorageSource("KafkaAzureBlobStorageSource"),
  kafkaAzureBlobStorageSink("KafkaAzureBlobStorageSink"),
  kafkaAzureCosmosDBSource("KafkaAzureCosmosDBSource"),
  kafkaAzureCosmosDBSink("KafkaAzureCosmosDBSink"),
  kafkaAzureSynapseAnalyticsSink("KafkaAzureSynapseAnalyticsSink");

  static PartnerConnectorType fromValue(String value) => switch (value) {
    "KafkaAzureBlobStorageSource" => .kafkaAzureBlobStorageSource,
    "KafkaAzureBlobStorageSink" => .kafkaAzureBlobStorageSink,
    "KafkaAzureCosmosDBSource" => .kafkaAzureCosmosDBSource,
    "KafkaAzureCosmosDBSink" => .kafkaAzureCosmosDBSink,
    "KafkaAzureSynapseAnalyticsSink" => .kafkaAzureSynapseAnalyticsSink,
    _ => throw ArgumentError('Unknown PartnerConnectorType value: $value'),
  };
}
