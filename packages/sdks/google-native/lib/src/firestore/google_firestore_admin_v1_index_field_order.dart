import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates that this field supports ordering by the specified order or comparing using =, !=, &lt;, &lt;=, &gt;, &gt;=.
enum GoogleFirestoreAdminV1IndexFieldOrder(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  orderUnspecified("ORDER_UNSPECIFIED"),
  ascending("ASCENDING"),
  descending("DESCENDING");

  static GoogleFirestoreAdminV1IndexFieldOrder fromValue(String value) =>
      switch (value) {
        "ORDER_UNSPECIFIED" => .orderUnspecified,
        "ASCENDING" => .ascending,
        "DESCENDING" => .descending,
        _ => throw ArgumentError(
          'Unknown GoogleFirestoreAdminV1IndexFieldOrder value: $value',
        ),
      };
}
