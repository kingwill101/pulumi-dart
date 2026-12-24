import 'package:pulumi/pulumi.dart' as pulumi;

/// FTT and RAID Level.
enum FttAndRaidLevel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unknown("Unknown"),
  ftt1Raid1("Ftt1Raid1"),
  ftt1Raid5("Ftt1Raid5"),
  ftt2Raid1("Ftt2Raid1"),
  ftt2Raid6("Ftt2Raid6"),
  ftt3Raid1("Ftt3Raid1");

  static FttAndRaidLevel fromValue(String value) => switch (value) {
    "Unknown" => .unknown,
    "Ftt1Raid1" => .ftt1Raid1,
    "Ftt1Raid5" => .ftt1Raid5,
    "Ftt2Raid1" => .ftt2Raid1,
    "Ftt2Raid6" => .ftt2Raid6,
    "Ftt3Raid1" => .ftt3Raid1,
    _ => throw ArgumentError('Unknown FttAndRaidLevel value: $value'),
  };
}
