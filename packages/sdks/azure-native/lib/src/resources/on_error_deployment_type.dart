import 'package:pulumi/pulumi.dart' as pulumi;

/// The deployment on error behavior type. Possible values are LastSuccessful and SpecificDeployment.
enum OnErrorDeploymentType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueLastSuccessful("LastSuccessful"),
  valueSpecificDeployment("SpecificDeployment");

  static OnErrorDeploymentType fromValue(String value) => switch (value) {
    "LastSuccessful" => .valueLastSuccessful,
    "SpecificDeployment" => .valueSpecificDeployment,
    _ => throw ArgumentError('Unknown OnErrorDeploymentType value: $value'),
  };
}
