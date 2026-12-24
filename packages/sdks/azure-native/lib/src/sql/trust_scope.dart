import 'package:pulumi/pulumi.dart' as pulumi;

enum TrustScope(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueGlobalTransactions("GlobalTransactions"),
  valueServiceBroker("ServiceBroker");

  static TrustScope fromValue(String value) => switch (value) {
    "GlobalTransactions" => .valueGlobalTransactions,
    "ServiceBroker" => .valueServiceBroker,
    _ => throw ArgumentError('Unknown TrustScope value: $value'),
  };
}
