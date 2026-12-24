import 'package:pulumi/pulumi.dart' as pulumi;

/// The format of the Operation Name for Application Insights telemetries. Default is Name.
enum OperationNameFormat(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueName("Name"),
  valueUrl("Url");

  static OperationNameFormat fromValue(String value) => switch (value) {
    "Name" => .valueName,
    "Url" => .valueUrl,
    _ => throw ArgumentError('Unknown OperationNameFormat value: $value'),
  };
}
