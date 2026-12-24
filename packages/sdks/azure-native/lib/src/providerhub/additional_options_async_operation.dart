import 'package:pulumi/pulumi.dart' as pulumi;

/// The additional options.
enum AdditionalOptionsAsyncOperation(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  protectedAsyncOperationPolling("ProtectedAsyncOperationPolling"),
  protectedAsyncOperationPollingAuditOnly(
    "ProtectedAsyncOperationPollingAuditOnly",
  );

  static AdditionalOptionsAsyncOperation fromValue(String value) =>
      switch (value) {
        "ProtectedAsyncOperationPolling" => .protectedAsyncOperationPolling,
        "ProtectedAsyncOperationPollingAuditOnly" =>
          .protectedAsyncOperationPollingAuditOnly,
        _ => throw ArgumentError(
          'Unknown AdditionalOptionsAsyncOperation value: $value',
        ),
      };
}
