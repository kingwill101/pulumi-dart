import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum SourceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  aWSEC2Instance("AWS::EC2::Instance"),
  aWSIoTThing("AWS::IoT::Thing"),
  aWSSSMManagedInstance("AWS::SSM::ManagedInstance");

  static SourceType fromValue(String value) => switch (value) {
    "AWS::EC2::Instance" => .aWSEC2Instance,
    "AWS::IoT::Thing" => .aWSIoTThing,
    "AWS::SSM::ManagedInstance" => .aWSSSMManagedInstance,
    _ => throw ArgumentError('Unknown SourceType value: $value'),
  };
}
