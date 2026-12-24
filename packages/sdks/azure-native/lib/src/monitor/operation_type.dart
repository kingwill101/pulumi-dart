import 'package:pulumi/pulumi.dart' as pulumi;

/// the operation associated with the notification and its value must be "scale"
enum OperationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueScale("Scale");

  static OperationType fromValue(String value) => switch (value) {
    "Scale" => .valueScale,
    _ => throw ArgumentError('Unknown OperationType value: $value'),
  };
}
