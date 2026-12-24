import 'package:pulumi/pulumi.dart' as pulumi;

/// Determines how new connections are handled by the load balancer when all backend instances are probed down.
enum ProbeNoHealthyBackendsBehavior(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAllProbedDown("AllProbedDown"),
  valueAllProbedUp("AllProbedUp");

  static ProbeNoHealthyBackendsBehavior fromValue(String value) =>
      switch (value) {
        "AllProbedDown" => .valueAllProbedDown,
        "AllProbedUp" => .valueAllProbedUp,
        _ => throw ArgumentError(
          'Unknown ProbeNoHealthyBackendsBehavior value: $value',
        ),
      };
}
