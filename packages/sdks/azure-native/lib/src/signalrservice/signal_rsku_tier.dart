import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional tier of this particular SKU. 'Standard' or 'Free'.
///
/// `Basic` is deprecated, use `Standard` instead.
enum SignalRSkuTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueFree("Free"),
  valueBasic("Basic"),
  valueStandard("Standard"),
  valuePremium("Premium");

  static SignalRSkuTier fromValue(String value) => switch (value) {
    "Free" => .valueFree,
    "Basic" => .valueBasic,
    "Standard" => .valueStandard,
    "Premium" => .valuePremium,
    _ => throw ArgumentError('Unknown SignalRSkuTier value: $value'),
  };
}
