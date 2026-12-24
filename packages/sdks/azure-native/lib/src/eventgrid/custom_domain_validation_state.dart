import 'package:pulumi/pulumi.dart' as pulumi;

/// Validation state for the custom domain. This is a read only property and is initially set to 'Pending' and will be updated to 'Approved' by Event Grid only after ownership of the domain name has been successfully validated.
enum CustomDomainValidationState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePending("Pending"),
  valueApproved("Approved"),
  valueErrorRetrievingDnsRecord("ErrorRetrievingDnsRecord");

  static CustomDomainValidationState fromValue(String value) => switch (value) {
    "Pending" => .valuePending,
    "Approved" => .valueApproved,
    "ErrorRetrievingDnsRecord" => .valueErrorRetrievingDnsRecord,
    _ => throw ArgumentError(
      'Unknown CustomDomainValidationState value: $value',
    ),
  };
}
