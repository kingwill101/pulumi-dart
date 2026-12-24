import 'package:pulumi/pulumi.dart' as pulumi;

/// A workload management network is required for all the tenant (workload) traffic. This traffic is only dedicated for Tenant workloads which are required to access internet or any other MSFT/Public endpoints.
enum IsWorkloadManagementNetworkEnabled(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTrue("True"),
  valueFalse("False");

  static IsWorkloadManagementNetworkEnabled fromValue(String value) =>
      switch (value) {
        "True" => .valueTrue,
        "False" => .valueFalse,
        _ => throw ArgumentError(
          'Unknown IsWorkloadManagementNetworkEnabled value: $value',
        ),
      };
}
