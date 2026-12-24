import 'package:pulumi/pulumi.dart' as pulumi;

/// Role type.
enum RoleTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueIOT("IOT"),
  valueASA("ASA"),
  valueFunctions("Functions"),
  valueCognitive("Cognitive"),
  valueMEC("MEC"),
  valueCloudEdgeManagement("CloudEdgeManagement"),
  valueKubernetes("Kubernetes");

  static RoleTypes fromValue(String value) => switch (value) {
    "IOT" => .valueIOT,
    "ASA" => .valueASA,
    "Functions" => .valueFunctions,
    "Cognitive" => .valueCognitive,
    "MEC" => .valueMEC,
    "CloudEdgeManagement" => .valueCloudEdgeManagement,
    "Kubernetes" => .valueKubernetes,
    _ => throw ArgumentError('Unknown RoleTypes value: $value'),
  };
}
