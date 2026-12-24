import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates which kind of Arc machine placement on-premises, such as HCI, SCVMM or VMware etc.
enum ArcKindEnum(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAVS("AVS"),
  valueHCI("HCI"),
  valueSCVMM("SCVMM"),
  valueVMware("VMware"),
  valueEPS("EPS"),
  valueGCP("GCP"),
  valueAWS("AWS");

  static ArcKindEnum fromValue(String value) => switch (value) {
    "AVS" => .valueAVS,
    "HCI" => .valueHCI,
    "SCVMM" => .valueSCVMM,
    "VMware" => .valueVMware,
    "EPS" => .valueEPS,
    "GCP" => .valueGCP,
    "AWS" => .valueAWS,
    _ => throw ArgumentError('Unknown ArcKindEnum value: $value'),
  };
}
