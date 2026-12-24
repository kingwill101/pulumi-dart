import 'package:pulumi/pulumi.dart' as pulumi;

/// Value indicating whether the health error is customer resolvable.
enum HealthErrorCustomerResolvability(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAllowed("Allowed"),
  valueNotAllowed("NotAllowed");

  static HealthErrorCustomerResolvability fromValue(String value) =>
      switch (value) {
        "Allowed" => .valueAllowed,
        "NotAllowed" => .valueNotAllowed,
        _ => throw ArgumentError(
          'Unknown HealthErrorCustomerResolvability value: $value',
        ),
      };
}
