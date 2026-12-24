import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies that the image or disk that is being used was licensed on-premises. &lt;br&gt;&lt;br&gt; For more information, see [Azure Hybrid Use Benefit for Windows Server](https://docs.microsoft.com/azure/virtual-machines/virtual-machines-windows-hybrid-use-benefit-licensing?toc=%2fazure%2fvirtual-machines%2fwindows%2ftoc.json)
enum HybridLicenseType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueAzureHybridBenefit("AzureHybridBenefit");

  static HybridLicenseType fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "AzureHybridBenefit" => .valueAzureHybridBenefit,
    _ => throw ArgumentError('Unknown HybridLicenseType value: $value'),
  };
}
