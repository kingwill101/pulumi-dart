import 'package:pulumi/pulumi.dart' as pulumi;

enum ProgressiveLambdaLifecycleStage(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  rECONCILESERVICE("RECONCILE_SERVICE"),
  pRESCALEUP("PRE_SCALE_UP"),
  pOSTSCALEUP("POST_SCALE_UP"),
  tESTTRAFFICSHIFT("TEST_TRAFFIC_SHIFT"),
  pOSTTESTTRAFFICSHIFT("POST_TEST_TRAFFIC_SHIFT"),
  pREPRODUCTIONTRAFFICSHIFT("PRE_PRODUCTION_TRAFFIC_SHIFT"),
  pRODUCTIONTRAFFICSHIFT("PRODUCTION_TRAFFIC_SHIFT"),
  pOSTPRODUCTIONTRAFFICSHIFT("POST_PRODUCTION_TRAFFIC_SHIFT");

  static ProgressiveLambdaLifecycleStage fromValue(String value) =>
      switch (value) {
        "RECONCILE_SERVICE" => .rECONCILESERVICE,
        "PRE_SCALE_UP" => .pRESCALEUP,
        "POST_SCALE_UP" => .pOSTSCALEUP,
        "TEST_TRAFFIC_SHIFT" => .tESTTRAFFICSHIFT,
        "POST_TEST_TRAFFIC_SHIFT" => .pOSTTESTTRAFFICSHIFT,
        "PRE_PRODUCTION_TRAFFIC_SHIFT" => .pREPRODUCTIONTRAFFICSHIFT,
        "PRODUCTION_TRAFFIC_SHIFT" => .pRODUCTIONTRAFFICSHIFT,
        "POST_PRODUCTION_TRAFFIC_SHIFT" => .pOSTPRODUCTIONTRAFFICSHIFT,
        _ => throw ArgumentError(
          'Unknown ProgressiveLambdaLifecycleStage value: $value',
        ),
      };
}
