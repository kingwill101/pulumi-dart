import 'package:pulumi/pulumi.dart' as pulumi;

/// The application client type
enum ClientType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("none"),
  valueDotnet("dotnet"),
  valueJava("java"),
  valuePython("python"),
  valueGo("go"),
  valuePhp("php"),
  valueRuby("ruby"),
  valueDjango("django"),
  valueNodejs("nodejs"),
  valueSpringBoot("springBoot"),
  valueKafkaSpringBoot("kafka-springBoot"),
  valueJmsSpringBoot("jms-springBoot"),
  valueDapr("dapr");

  static ClientType fromValue(String value) => switch (value) {
    "none" => .valueNone,
    "dotnet" => .valueDotnet,
    "java" => .valueJava,
    "python" => .valuePython,
    "go" => .valueGo,
    "php" => .valuePhp,
    "ruby" => .valueRuby,
    "django" => .valueDjango,
    "nodejs" => .valueNodejs,
    "springBoot" => .valueSpringBoot,
    "kafka-springBoot" => .valueKafkaSpringBoot,
    "jms-springBoot" => .valueJmsSpringBoot,
    "dapr" => .valueDapr,
    _ => throw ArgumentError('Unknown ClientType value: $value'),
  };
}
