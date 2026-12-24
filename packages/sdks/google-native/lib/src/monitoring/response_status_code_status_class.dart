import 'package:pulumi/pulumi.dart' as pulumi;

/// A class of status codes to accept.
enum ResponseStatusCodeStatusClass(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  statusClassUnspecified("STATUS_CLASS_UNSPECIFIED"),
  statusClass1xx("STATUS_CLASS_1XX"),
  statusClass2xx("STATUS_CLASS_2XX"),
  statusClass3xx("STATUS_CLASS_3XX"),
  statusClass4xx("STATUS_CLASS_4XX"),
  statusClass5xx("STATUS_CLASS_5XX"),
  statusClassAny("STATUS_CLASS_ANY");

  static ResponseStatusCodeStatusClass fromValue(String value) =>
      switch (value) {
        "STATUS_CLASS_UNSPECIFIED" => .statusClassUnspecified,
        "STATUS_CLASS_1XX" => .statusClass1xx,
        "STATUS_CLASS_2XX" => .statusClass2xx,
        "STATUS_CLASS_3XX" => .statusClass3xx,
        "STATUS_CLASS_4XX" => .statusClass4xx,
        "STATUS_CLASS_5XX" => .statusClass5xx,
        "STATUS_CLASS_ANY" => .statusClassAny,
        _ => throw ArgumentError(
          'Unknown ResponseStatusCodeStatusClass value: $value',
        ),
      };
}
