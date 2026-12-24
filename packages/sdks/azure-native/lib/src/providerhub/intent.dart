import 'package:pulumi/pulumi.dart' as pulumi;

/// The intent.
enum Intent(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  nOTSPECIFIED("NOT_SPECIFIED"),
  lOWPRIVILEGE("LOW_PRIVILEGE"),
  dEFERREDACCESSCHECK("DEFERRED_ACCESS_CHECK"),
  rPCONTRACT("RP_CONTRACT");

  static Intent fromValue(String value) => switch (value) {
    "NOT_SPECIFIED" => .nOTSPECIFIED,
    "LOW_PRIVILEGE" => .lOWPRIVILEGE,
    "DEFERRED_ACCESS_CHECK" => .dEFERREDACCESSCHECK,
    "RP_CONTRACT" => .rPCONTRACT,
    _ => throw ArgumentError('Unknown Intent value: $value'),
  };
}
