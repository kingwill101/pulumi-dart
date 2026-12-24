import 'package:pulumi/pulumi.dart' as pulumi;

enum EnterpriseCrmEventbusProtoTaskMetadataSystem(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  unspecifiedSystem("UNSPECIFIED_SYSTEM"),
  generic("GENERIC"),
  buganizer("BUGANIZER"),
  salesforce("SALESFORCE"),
  cloudSql("CLOUD_SQL"),
  plx("PLX"),
  sheets("SHEETS"),
  googleGroups("GOOGLE_GROUPS"),
  email("EMAIL"),
  spanner("SPANNER"),
  dataBridge("DATA_BRIDGE");

  static EnterpriseCrmEventbusProtoTaskMetadataSystem fromValue(String value) =>
      switch (value) {
        "UNSPECIFIED_SYSTEM" => .unspecifiedSystem,
        "GENERIC" => .generic,
        "BUGANIZER" => .buganizer,
        "SALESFORCE" => .salesforce,
        "CLOUD_SQL" => .cloudSql,
        "PLX" => .plx,
        "SHEETS" => .sheets,
        "GOOGLE_GROUPS" => .googleGroups,
        "EMAIL" => .email,
        "SPANNER" => .spanner,
        "DATA_BRIDGE" => .dataBridge,
        _ => throw ArgumentError(
          'Unknown EnterpriseCrmEventbusProtoTaskMetadataSystem value: $value',
        ),
      };
}
