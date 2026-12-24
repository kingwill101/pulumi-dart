// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FeedDetailsAzureEventHubSettings({
  /// SAS token
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  final pulumi.Input<String?>? azureSasToken,

  /// Blob store connection string for authentication.
  final pulumi.Input<String?>? azureStorageConnectionString,

  /// Blob storage container name.
  final pulumi.Input<String?>? azureStorageContainer,

  /// Event hub consumer group to read from.
  required final pulumi.Input<String> consumerGroup,

  /// Event hub connection string for authentication.
  required final pulumi.Input<String> eventHubConnectionString,

  /// (Output)
  /// Event hub namespace
  final pulumi.Input<String?>? eventHubNamespace,

  /// Event hub to read from.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureSasToken': ?azureSasToken,
      'azureStorageConnectionString': ?azureStorageConnectionString,
      'azureStorageContainer': ?azureStorageContainer,
      'consumerGroup': consumerGroup,
      'eventHubConnectionString': eventHubConnectionString,
      'eventHubNamespace': ?eventHubNamespace,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureSasToken: pulumi.decodeOptionalInput(
        map['azureSasToken'],
        pulumi.decodeString,
      ),
      azureStorageConnectionString: pulumi.decodeOptionalInput(
        map['azureStorageConnectionString'],
        pulumi.decodeString,
      ),
      azureStorageContainer: pulumi.decodeOptionalInput(
        map['azureStorageContainer'],
        pulumi.decodeString,
      ),
      consumerGroup: pulumi.decodeInput(
        map['consumerGroup'],
        pulumi.decodeString,
      ),
      eventHubConnectionString: pulumi.decodeInput(
        map['eventHubConnectionString'],
        pulumi.decodeString,
      ),
      eventHubNamespace: pulumi.decodeOptionalInput(
        map['eventHubNamespace'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
