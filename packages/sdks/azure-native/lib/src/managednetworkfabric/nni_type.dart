import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of NNI used. Example: CE | NPB
enum NniType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueCE("CE"),
  valueNPB("NPB");

  static NniType fromValue(String value) => switch (value) {
    "CE" => .valueCE,
    "NPB" => .valueNPB,
    _ => throw ArgumentError('Unknown NniType value: $value'),
  };
}
