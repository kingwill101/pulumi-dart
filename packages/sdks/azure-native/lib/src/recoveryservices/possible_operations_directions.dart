import 'package:pulumi/pulumi.dart' as pulumi;

enum PossibleOperationsDirections(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePrimaryToRecovery("PrimaryToRecovery"),
  valueRecoveryToPrimary("RecoveryToPrimary");

  static PossibleOperationsDirections fromValue(String value) =>
      switch (value) {
        "PrimaryToRecovery" => .valuePrimaryToRecovery,
        "RecoveryToPrimary" => .valueRecoveryToPrimary,
        _ => throw ArgumentError(
          'Unknown PossibleOperationsDirections value: $value',
        ),
      };
}
