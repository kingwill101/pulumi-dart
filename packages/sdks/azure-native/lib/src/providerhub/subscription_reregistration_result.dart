import 'package:pulumi/pulumi.dart' as pulumi;

/// The subscription reregistration result.
enum SubscriptionReregistrationResult(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  notApplicable("NotApplicable"),
  conditionalUpdate("ConditionalUpdate"),
  forcedUpdate("ForcedUpdate"),
  failed("Failed");

  static SubscriptionReregistrationResult fromValue(String value) =>
      switch (value) {
        "NotApplicable" => .notApplicable,
        "ConditionalUpdate" => .conditionalUpdate,
        "ForcedUpdate" => .forcedUpdate,
        "Failed" => .failed,
        _ => throw ArgumentError(
          'Unknown SubscriptionReregistrationResult value: $value',
        ),
      };
}
