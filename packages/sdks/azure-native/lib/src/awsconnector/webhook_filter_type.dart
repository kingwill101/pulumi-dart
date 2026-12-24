import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum WebhookFilterType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  aCTORACCOUNTID("ACTOR_ACCOUNT_ID"),
  bASEREF("BASE_REF"),
  cOMMITMESSAGE("COMMIT_MESSAGE"),
  eVENT("EVENT"),
  fILEPATH("FILE_PATH"),
  hEADREF("HEAD_REF"),
  rELEASENAME("RELEASE_NAME"),
  tAGNAME("TAG_NAME"),
  wORKFLOWNAME("WORKFLOW_NAME");

  static WebhookFilterType fromValue(String value) => switch (value) {
    "ACTOR_ACCOUNT_ID" => .aCTORACCOUNTID,
    "BASE_REF" => .bASEREF,
    "COMMIT_MESSAGE" => .cOMMITMESSAGE,
    "EVENT" => .eVENT,
    "FILE_PATH" => .fILEPATH,
    "HEAD_REF" => .hEADREF,
    "RELEASE_NAME" => .rELEASENAME,
    "TAG_NAME" => .tAGNAME,
    "WORKFLOW_NAME" => .wORKFLOWNAME,
    _ => throw ArgumentError('Unknown WebhookFilterType value: $value'),
  };
}
