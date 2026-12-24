import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum PropertyValueType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  pLAINTEXT("PLAIN_TEXT"),
  sTRINGIFIEDJSON("STRINGIFIED_JSON");

  static PropertyValueType fromValue(String value) => switch (value) {
    "PLAIN_TEXT" => .pLAINTEXT,
    "STRINGIFIED_JSON" => .sTRINGIFIEDJSON,
    _ => throw ArgumentError('Unknown PropertyValueType value: $value'),
  };
}
