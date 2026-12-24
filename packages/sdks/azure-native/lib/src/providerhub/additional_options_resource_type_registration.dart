import 'package:pulumi/pulumi.dart' as pulumi;

/// The additional options.
enum AdditionalOptionsResourceTypeRegistration(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  protectedAsyncOperationPolling("ProtectedAsyncOperationPolling"),
  protectedAsyncOperationPollingAuditOnly(
    "ProtectedAsyncOperationPollingAuditOnly",
  );

  static AdditionalOptionsResourceTypeRegistration fromValue(String value) =>
      switch (value) {
        "ProtectedAsyncOperationPolling" => .protectedAsyncOperationPolling,
        "ProtectedAsyncOperationPollingAuditOnly" =>
          .protectedAsyncOperationPollingAuditOnly,
        _ => throw ArgumentError(
          'Unknown AdditionalOptionsResourceTypeRegistration value: $value',
        ),
      };
}
