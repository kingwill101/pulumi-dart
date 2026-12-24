import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of interconnect, which can take one of the following values: - PARTNER: A partner-managed interconnection shared between customers though a partner. - DEDICATED: A dedicated physical interconnection with the customer. Note that a value IT_PRIVATE has been deprecated in favor of DEDICATED.
enum InterconnectInterconnectTypeComputeBeta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  dedicated("DEDICATED"),
  itPrivate("IT_PRIVATE"),
  partner("PARTNER");

  static InterconnectInterconnectTypeComputeBeta fromValue(String value) =>
      switch (value) {
        "DEDICATED" => .dedicated,
        "IT_PRIVATE" => .itPrivate,
        "PARTNER" => .partner,
        _ => throw ArgumentError(
          'Unknown InterconnectInterconnectTypeComputeBeta value: $value',
        ),
      };
}
