import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of interconnect attachment this is, which can take one of the following values: - DEDICATED: an attachment to a Dedicated Interconnect. - PARTNER: an attachment to a Partner Interconnect, created by the customer. - PARTNER_PROVIDER: an attachment to a Partner Interconnect, created by the partner.
enum InterconnectAttachmentTypeComputeBeta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  dedicated("DEDICATED"),
  partner("PARTNER"),
  partnerProvider("PARTNER_PROVIDER");

  static InterconnectAttachmentTypeComputeBeta fromValue(String value) =>
      switch (value) {
        "DEDICATED" => .dedicated,
        "PARTNER" => .partner,
        "PARTNER_PROVIDER" => .partnerProvider,
        _ => throw ArgumentError(
          'Unknown InterconnectAttachmentTypeComputeBeta value: $value',
        ),
      };
}
