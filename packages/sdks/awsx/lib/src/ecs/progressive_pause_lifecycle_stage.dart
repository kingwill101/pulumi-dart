import 'package:pulumi/pulumi.dart' as pulumi;

enum ProgressivePauseLifecycleStage(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  rECONCILESERVICE("RECONCILE_SERVICE"),
  pRESCALEUP("PRE_SCALE_UP"),
  pOSTSCALEUP("POST_SCALE_UP"),
  pOSTTESTTRAFFICSHIFT("POST_TEST_TRAFFIC_SHIFT"),
  pREPRODUCTIONTRAFFICSHIFT("PRE_PRODUCTION_TRAFFIC_SHIFT"),
  pOSTPRODUCTIONTRAFFICSHIFT("POST_PRODUCTION_TRAFFIC_SHIFT");

  static ProgressivePauseLifecycleStage fromValue(String value) =>
      switch (value) {
        "RECONCILE_SERVICE" => .rECONCILESERVICE,
        "PRE_SCALE_UP" => .pRESCALEUP,
        "POST_SCALE_UP" => .pOSTSCALEUP,
        "POST_TEST_TRAFFIC_SHIFT" => .pOSTTESTTRAFFICSHIFT,
        "PRE_PRODUCTION_TRAFFIC_SHIFT" => .pREPRODUCTIONTRAFFICSHIFT,
        "POST_PRODUCTION_TRAFFIC_SHIFT" => .pOSTPRODUCTIONTRAFFICSHIFT,
        _ => throw ArgumentError(
          'Unknown ProgressivePauseLifecycleStage value: $value',
        ),
      };
}
