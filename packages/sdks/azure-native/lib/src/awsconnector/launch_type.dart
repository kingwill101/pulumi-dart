import 'package:pulumi/pulumi.dart' as pulumi;

/// The launch type on which to run your service. For more information, see [Amazon ECS Launch Types](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/launch_types.html) in the *Amazon Elastic Container Service Developer Guide*.
enum LaunchType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  eC2("EC2"),
  eXTERNAL("EXTERNAL"),
  fARGATE("FARGATE");

  static LaunchType fromValue(String value) => switch (value) {
    "EC2" => .eC2,
    "EXTERNAL" => .eXTERNAL,
    "FARGATE" => .fARGATE,
    _ => throw ArgumentError('Unknown LaunchType value: $value'),
  };
}
