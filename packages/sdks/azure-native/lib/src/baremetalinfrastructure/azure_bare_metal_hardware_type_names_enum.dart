import 'package:pulumi/pulumi.dart' as pulumi;

/// Name of the hardware type (vendor and/or their product name)
enum AzureBareMetalHardwareTypeNamesEnum(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueCiscoUCS("Cisco_UCS"),
  valueHPE("HPE"),
  valueSDFLEX("SDFLEX");

  static AzureBareMetalHardwareTypeNamesEnum fromValue(String value) =>
      switch (value) {
        "Cisco_UCS" => .valueCiscoUCS,
        "HPE" => .valueHPE,
        "SDFLEX" => .valueSDFLEX,
        _ => throw ArgumentError(
          'Unknown AzureBareMetalHardwareTypeNamesEnum value: $value',
        ),
      };
}
