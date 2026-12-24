import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of rebalance behavior that will be used for recreating virtual machines in the scale set across availability zones. Default and only supported value for now is CreateBeforeDelete.
enum RebalanceBehavior(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  createBeforeDelete("CreateBeforeDelete");

  static RebalanceBehavior fromValue(String value) => switch (value) {
    "CreateBeforeDelete" => .createBeforeDelete,
    _ => throw ArgumentError('Unknown RebalanceBehavior value: $value'),
  };
}
