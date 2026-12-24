import 'package:pulumi/pulumi.dart' as pulumi;

/// The concurrency type of deploying StackSets operations in regions, could be in parallel or one region at a time
enum OperationPreferencesRegionConcurrencyType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  pARALLEL("PARALLEL"),
  sEQUENTIAL("SEQUENTIAL");

  static OperationPreferencesRegionConcurrencyType fromValue(String value) =>
      switch (value) {
        "PARALLEL" => .pARALLEL,
        "SEQUENTIAL" => .sEQUENTIAL,
        _ => throw ArgumentError(
          'Unknown OperationPreferencesRegionConcurrencyType value: $value',
        ),
      };
}
