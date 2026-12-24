import 'package:pulumi/pulumi.dart' as pulumi;

/// Scope of the quota decides how the quota counter gets applied and evaluate for quota violation. If the Scope is set as PROXY, then all the operations defined for the APIproduct that are associated with the same proxy will share the same quota counter set at the APIproduct level, making it a global counter at a proxy level. If the Scope is set as OPERATION, then each operations get the counter set at the API product dedicated, making it a local counter. Note that, the QuotaCounterScope applies only when an operation does not have dedicated quota set for itself.
enum ApiProductQuotaCounterScope(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  quotaCounterScopeUnspecified("QUOTA_COUNTER_SCOPE_UNSPECIFIED"),
  proxy("PROXY"),
  operation("OPERATION");

  static ApiProductQuotaCounterScope fromValue(String value) => switch (value) {
    "QUOTA_COUNTER_SCOPE_UNSPECIFIED" => .quotaCounterScopeUnspecified,
    "PROXY" => .proxy,
    "OPERATION" => .operation,
    _ => throw ArgumentError(
      'Unknown ApiProductQuotaCounterScope value: $value',
    ),
  };
}
