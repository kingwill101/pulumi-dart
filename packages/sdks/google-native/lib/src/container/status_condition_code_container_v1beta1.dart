import 'package:pulumi/pulumi.dart' as pulumi;

/// Machine-friendly representation of the condition Deprecated. Use canonical_code instead.
enum StatusConditionCodeContainerV1beta1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unknown("UNKNOWN"),
  gceStockout("GCE_STOCKOUT"),
  gkeServiceAccountDeleted("GKE_SERVICE_ACCOUNT_DELETED"),
  gceQuotaExceeded("GCE_QUOTA_EXCEEDED"),
  setByOperator("SET_BY_OPERATOR"),
  cloudKmsKeyError("CLOUD_KMS_KEY_ERROR"),
  caExpiring("CA_EXPIRING");

  static StatusConditionCodeContainerV1beta1 fromValue(String value) =>
      switch (value) {
        "UNKNOWN" => .unknown,
        "GCE_STOCKOUT" => .gceStockout,
        "GKE_SERVICE_ACCOUNT_DELETED" => .gkeServiceAccountDeleted,
        "GCE_QUOTA_EXCEEDED" => .gceQuotaExceeded,
        "SET_BY_OPERATOR" => .setByOperator,
        "CLOUD_KMS_KEY_ERROR" => .cloudKmsKeyError,
        "CA_EXPIRING" => .caExpiring,
        _ => throw ArgumentError(
          'Unknown StatusConditionCodeContainerV1beta1 value: $value',
        ),
      };
}
