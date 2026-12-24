import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the configuration for transfer.
enum TransferConfigurationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTransferAll("TransferAll"),
  valueTransferUsingFilter("TransferUsingFilter");

  static TransferConfigurationType fromValue(String value) => switch (value) {
    "TransferAll" => .valueTransferAll,
    "TransferUsingFilter" => .valueTransferUsingFilter,
    _ => throw ArgumentError('Unknown TransferConfigurationType value: $value'),
  };
}
