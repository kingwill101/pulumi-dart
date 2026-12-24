import 'package:pulumi/pulumi.dart' as pulumi;

/// The expander to use when scaling up. If not specified, the default is 'random'. See [expanders](https://github.com/kubernetes/autoscaler/blob/master/cluster-autoscaler/FAQ.md#what-are-expanders) for more information.
enum Expander(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueLeastWaste("least-waste"),
  valueMostPods("most-pods"),
  valuePriority("priority"),
  valueRandom("random");

  static Expander fromValue(String value) => switch (value) {
    "least-waste" => .valueLeastWaste,
    "most-pods" => .valueMostPods,
    "priority" => .valuePriority,
    "random" => .valueRandom,
    _ => throw ArgumentError('Unknown Expander value: $value'),
  };
}
