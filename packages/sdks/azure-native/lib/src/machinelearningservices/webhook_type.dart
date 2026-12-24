import 'package:pulumi/pulumi.dart' as pulumi;

/// [Required] Specifies the type of service to send a callback
enum WebhookType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  azureDevOps("AzureDevOps");

  static WebhookType fromValue(String value) => switch (value) {
    "AzureDevOps" => .azureDevOps,
    _ => throw ArgumentError('Unknown WebhookType value: $value'),
  };
}
