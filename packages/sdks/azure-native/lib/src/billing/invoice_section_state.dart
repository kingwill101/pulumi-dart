import 'package:pulumi/pulumi.dart' as pulumi;

/// Identifies the status of an invoice section.
enum InvoiceSectionState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  other("Other"),
  active("Active"),
  deleted("Deleted"),
  disabled("Disabled"),
  underReview("UnderReview"),
  warned("Warned"),
  restricted("Restricted");

  static InvoiceSectionState fromValue(String value) => switch (value) {
    "Other" => .other,
    "Active" => .active,
    "Deleted" => .deleted,
    "Disabled" => .disabled,
    "UnderReview" => .underReview,
    "Warned" => .warned,
    "Restricted" => .restricted,
    _ => throw ArgumentError('Unknown InvoiceSectionState value: $value'),
  };
}
