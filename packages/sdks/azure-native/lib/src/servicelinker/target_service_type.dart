import 'package:pulumi/pulumi.dart' as pulumi;

/// The target service type.
enum TargetServiceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAzureResource("AzureResource"),
  valueConfluentBootstrapServer("ConfluentBootstrapServer"),
  valueConfluentSchemaRegistry("ConfluentSchemaRegistry"),
  valueSelfHostedServer("SelfHostedServer");

  static TargetServiceType fromValue(String value) => switch (value) {
    "AzureResource" => .valueAzureResource,
    "ConfluentBootstrapServer" => .valueConfluentBootstrapServer,
    "ConfluentSchemaRegistry" => .valueConfluentSchemaRegistry,
    "SelfHostedServer" => .valueSelfHostedServer,
    _ => throw ArgumentError('Unknown TargetServiceType value: $value'),
  };
}
