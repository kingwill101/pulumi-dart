import 'package:pulumi/pulumi.dart' as pulumi;

/// The language name, for example Python.
enum Language(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePython("Python");

  static Language fromValue(String value) => switch (value) {
    "Python" => .valuePython,
    _ => throw ArgumentError('Unknown Language value: $value'),
  };
}
