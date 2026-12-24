import 'package:pulumi/pulumi.dart' as pulumi;

/// The SAS Expiration Action defines the action to be performed when sasPolicy.sasExpirationPeriod is violated. The 'Log' action can be used for audit purposes and the 'Block' action can be used to block and deny the usage of SAS tokens that do not adhere to the sas policy expiration period.
enum ExpirationAction(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueLog("Log"),
  valueBlock("Block");

  static ExpirationAction fromValue(String value) => switch (value) {
    "Log" => .valueLog,
    "Block" => .valueBlock,
    _ => throw ArgumentError('Unknown ExpirationAction value: $value'),
  };
}
