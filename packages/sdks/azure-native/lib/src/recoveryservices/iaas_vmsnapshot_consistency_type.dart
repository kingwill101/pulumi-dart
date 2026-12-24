import 'package:pulumi/pulumi.dart' as pulumi;

enum IaasVMSnapshotConsistencyType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueOnlyCrashConsistent("OnlyCrashConsistent");

  static IaasVMSnapshotConsistencyType fromValue(String value) =>
      switch (value) {
        "OnlyCrashConsistent" => .valueOnlyCrashConsistent,
        _ => throw ArgumentError(
          'Unknown IaasVMSnapshotConsistencyType value: $value',
        ),
      };
}
