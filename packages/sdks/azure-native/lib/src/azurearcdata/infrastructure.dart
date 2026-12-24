import 'package:pulumi/pulumi.dart' as pulumi;

/// The infrastructure the data controller is running on.
enum Infrastructure(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAzure("azure"),
  valueGcp("gcp"),
  valueAws("aws"),
  valueAlibaba("alibaba"),
  valueOnpremises("onpremises"),
  valueOther("other");

  static Infrastructure fromValue(String value) => switch (value) {
    "azure" => .valueAzure,
    "gcp" => .valueGcp,
    "aws" => .valueAws,
    "alibaba" => .valueAlibaba,
    "onpremises" => .valueOnpremises,
    "other" => .valueOther,
    _ => throw ArgumentError('Unknown Infrastructure value: $value'),
  };
}
