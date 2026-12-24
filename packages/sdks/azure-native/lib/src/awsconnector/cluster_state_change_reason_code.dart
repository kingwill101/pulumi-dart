import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum ClusterStateChangeReasonCode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  aLLSTEPSCOMPLETED("ALL_STEPS_COMPLETED"),
  bOOTSTRAPFAILURE("BOOTSTRAP_FAILURE"),
  iNSTANCEFAILURE("INSTANCE_FAILURE"),
  iNSTANCEFLEETTIMEOUT("INSTANCE_FLEET_TIMEOUT"),
  iNTERNALERROR("INTERNAL_ERROR"),
  sTEPFAILURE("STEP_FAILURE"),
  uSERREQUEST("USER_REQUEST"),
  vALIDATIONERROR("VALIDATION_ERROR");

  static ClusterStateChangeReasonCode fromValue(String value) =>
      switch (value) {
        "ALL_STEPS_COMPLETED" => .aLLSTEPSCOMPLETED,
        "BOOTSTRAP_FAILURE" => .bOOTSTRAPFAILURE,
        "INSTANCE_FAILURE" => .iNSTANCEFAILURE,
        "INSTANCE_FLEET_TIMEOUT" => .iNSTANCEFLEETTIMEOUT,
        "INTERNAL_ERROR" => .iNTERNALERROR,
        "STEP_FAILURE" => .sTEPFAILURE,
        "USER_REQUEST" => .uSERREQUEST,
        "VALIDATION_ERROR" => .vALIDATIONERROR,
        _ => throw ArgumentError(
          'Unknown ClusterStateChangeReasonCode value: $value',
        ),
      };
}
