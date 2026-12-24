import 'package:pulumi/pulumi.dart' as pulumi;

/// The mode of operation for runtime protection.
enum RuntimeProtectionEnforcementLevel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAudit("Audit"),
  valueDisabled("Disabled"),
  valueOnDemand("OnDemand"),
  valuePassive("Passive"),
  valueRealTime("RealTime");

  static RuntimeProtectionEnforcementLevel fromValue(String value) =>
      switch (value) {
        "Audit" => .valueAudit,
        "Disabled" => .valueDisabled,
        "OnDemand" => .valueOnDemand,
        "Passive" => .valuePassive,
        "RealTime" => .valueRealTime,
        _ => throw ArgumentError(
          'Unknown RuntimeProtectionEnforcementLevel value: $value',
        ),
      };
}
