import 'package:pulumi/pulumi.dart' as pulumi;

/// The failover deployment model.
enum FailoverDeploymentModel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotApplicable("NotApplicable"),
  valueClassic("Classic"),
  valueResourceManager("ResourceManager");

  static FailoverDeploymentModel fromValue(String value) => switch (value) {
    "NotApplicable" => .valueNotApplicable,
    "Classic" => .valueClassic,
    "ResourceManager" => .valueResourceManager,
    _ => throw ArgumentError('Unknown FailoverDeploymentModel value: $value'),
  };
}
