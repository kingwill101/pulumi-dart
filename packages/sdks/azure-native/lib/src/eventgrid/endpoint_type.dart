import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the endpoint for the event subscription destination.
enum EndpointType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueWebHook("WebHook"),
  valueEventHub("EventHub"),
  valueStorageQueue("StorageQueue"),
  valueHybridConnection("HybridConnection"),
  valueServiceBusQueue("ServiceBusQueue"),
  valueServiceBusTopic("ServiceBusTopic"),
  valueAzureFunction("AzureFunction"),
  valueMonitorAlert("MonitorAlert"),
  valueNamespaceTopic("NamespaceTopic");

  static EndpointType fromValue(String value) => switch (value) {
    "WebHook" => .valueWebHook,
    "EventHub" => .valueEventHub,
    "StorageQueue" => .valueStorageQueue,
    "HybridConnection" => .valueHybridConnection,
    "ServiceBusQueue" => .valueServiceBusQueue,
    "ServiceBusTopic" => .valueServiceBusTopic,
    "AzureFunction" => .valueAzureFunction,
    "MonitorAlert" => .valueMonitorAlert,
    "NamespaceTopic" => .valueNamespaceTopic,
    _ => throw ArgumentError('Unknown EndpointType value: $value'),
  };
}
