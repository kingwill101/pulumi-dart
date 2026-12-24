import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes how a Domains resource is being managed.
enum DomainManagement(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  azureManaged("AzureManaged"),
  customerManaged("CustomerManaged"),
  customerManagedInExchangeOnline("CustomerManagedInExchangeOnline");

  static DomainManagement fromValue(String value) => switch (value) {
    "AzureManaged" => .azureManaged,
    "CustomerManaged" => .customerManaged,
    "CustomerManagedInExchangeOnline" => .customerManagedInExchangeOnline,
    _ => throw ArgumentError('Unknown DomainManagement value: $value'),
  };
}
