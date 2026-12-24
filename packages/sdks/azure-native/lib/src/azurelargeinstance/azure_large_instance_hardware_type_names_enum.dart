import 'package:pulumi/pulumi.dart' as pulumi;

/// the hardware type of the storage instance
enum AzureLargeInstanceHardwareTypeNamesEnum(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  ciscoUCS("Cisco_UCS"),
  hPE("HPE"),
  sDFLEX("SDFLEX");

  static AzureLargeInstanceHardwareTypeNamesEnum fromValue(String value) =>
      switch (value) {
        "Cisco_UCS" => .ciscoUCS,
        "HPE" => .hPE,
        "SDFLEX" => .sDFLEX,
        _ => throw ArgumentError(
          'Unknown AzureLargeInstanceHardwareTypeNamesEnum value: $value',
        ),
      };
}
