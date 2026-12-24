import 'package:pulumi/pulumi.dart' as pulumi;

/// Some resources do not support deletion.  This flag will denote how the stack should handle those resources.
enum ResourcesWithoutDeleteSupportAction(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  detach("detach"),
  fail("fail");

  static ResourcesWithoutDeleteSupportAction fromValue(String value) =>
      switch (value) {
        "detach" => .detach,
        "fail" => .fail,
        _ => throw ArgumentError(
          'Unknown ResourcesWithoutDeleteSupportAction value: $value',
        ),
      };
}
