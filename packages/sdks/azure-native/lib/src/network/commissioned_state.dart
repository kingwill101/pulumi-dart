import 'package:pulumi/pulumi.dart' as pulumi;

/// The commissioned state of the Custom IP Prefix.
enum CommissionedState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueProvisioning("Provisioning"),
  valueProvisioned("Provisioned"),
  valueCommissioning("Commissioning"),
  valueCommissionedNoInternetAdvertise("CommissionedNoInternetAdvertise"),
  valueCommissioned("Commissioned"),
  valueDecommissioning("Decommissioning"),
  valueDeprovisioning("Deprovisioning"),
  valueDeprovisioned("Deprovisioned");

  static CommissionedState fromValue(String value) => switch (value) {
    "Provisioning" => .valueProvisioning,
    "Provisioned" => .valueProvisioned,
    "Commissioning" => .valueCommissioning,
    "CommissionedNoInternetAdvertise" => .valueCommissionedNoInternetAdvertise,
    "Commissioned" => .valueCommissioned,
    "Decommissioning" => .valueDecommissioning,
    "Deprovisioning" => .valueDeprovisioning,
    "Deprovisioned" => .valueDeprovisioned,
    _ => throw ArgumentError('Unknown CommissionedState value: $value'),
  };
}
