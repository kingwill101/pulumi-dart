import 'package:pulumi/pulumi.dart' as pulumi;

/// This property only applies to JSON serialization of outputs only. It is not applicable to inputs. This property specifies the format of the JSON the output will be written in. The currently supported values are 'lineSeparated' indicating the output will be formatted by having each JSON object separated by a new line and 'array' indicating the output will be formatted as an array of JSON objects. Default value is 'lineSeparated' if left null.
enum JsonOutputSerializationFormat(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueLineSeparated("LineSeparated"),
  valueArray("Array");

  static JsonOutputSerializationFormat fromValue(String value) =>
      switch (value) {
        "LineSeparated" => .valueLineSeparated,
        "Array" => .valueArray,
        _ => throw ArgumentError(
          'Unknown JsonOutputSerializationFormat value: $value',
        ),
      };
}
