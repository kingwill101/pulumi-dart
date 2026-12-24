import 'package:pulumi/pulumi.dart' as pulumi;

/// The data type of the parameter, such as ``text`` or ``aws:ec2:image``. The default is ``text``.
enum DataType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  awsEc2Image("aws:ec2:image"),
  text("text");

  static DataType fromValue(String value) => switch (value) {
    "aws:ec2:image" => .awsEc2Image,
    "text" => .text,
    _ => throw ArgumentError('Unknown DataType value: $value'),
  };
}
