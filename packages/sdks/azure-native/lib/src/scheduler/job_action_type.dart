import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the job action type.
enum JobActionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueHttp("Http"),
  valueHttps("Https"),
  valueStorageQueue("StorageQueue"),
  valueServiceBusQueue("ServiceBusQueue"),
  valueServiceBusTopic("ServiceBusTopic");

  static JobActionType fromValue(String value) => switch (value) {
    "Http" => .valueHttp,
    "Https" => .valueHttps,
    "StorageQueue" => .valueStorageQueue,
    "ServiceBusQueue" => .valueServiceBusQueue,
    "ServiceBusTopic" => .valueServiceBusTopic,
    _ => throw ArgumentError('Unknown JobActionType value: $value'),
  };
}
