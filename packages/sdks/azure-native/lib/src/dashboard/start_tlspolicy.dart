import 'package:pulumi/pulumi.dart' as pulumi;

/// The StartTLSPolicy setting of the SMTP configuration
/// https://pkg.go.dev/github.com/go-mail/mail#StartTLSPolicy
enum StartTLSPolicy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueOpportunisticStartTLS("OpportunisticStartTLS"),
  valueMandatoryStartTLS("MandatoryStartTLS"),
  valueNoStartTLS("NoStartTLS");

  static StartTLSPolicy fromValue(String value) => switch (value) {
    "OpportunisticStartTLS" => .valueOpportunisticStartTLS,
    "MandatoryStartTLS" => .valueMandatoryStartTLS,
    "NoStartTLS" => .valueNoStartTLS,
    _ => throw ArgumentError('Unknown StartTLSPolicy value: $value'),
  };
}
