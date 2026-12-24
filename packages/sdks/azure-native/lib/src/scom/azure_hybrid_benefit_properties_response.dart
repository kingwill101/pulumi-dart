// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties to maximize savings by using Azure Hybrid Benefit
class const AzureHybridBenefitPropertiesResponse({
  /// SCOM license type. Maximize savings by using license you already own
  final pulumi.Input<String?>? scomLicenseType,

  /// SQL Server license type. Maximize savings by using Azure Hybrid Benefit for SQL Server with license you already own
  final pulumi.Input<String?>? sqlServerLicenseType,

  /// Specifies that the image or disk that is being used was licensed on-premises. &lt;br&gt;&lt;br&gt; For more information, see [Azure Hybrid Use Benefit for Windows Server](https://docs.microsoft.com/azure/virtual-machines/virtual-machines-windows-hybrid-use-benefit-licensing?toc=%2fazure%2fvirtual-machines%2fwindows%2ftoc.json)
  final pulumi.Input<String?>? windowsServerLicenseType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'scomLicenseType': ?scomLicenseType,
      'sqlServerLicenseType': ?sqlServerLicenseType,
      'windowsServerLicenseType': ?windowsServerLicenseType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scomLicenseType: pulumi.decodeOptionalInput(
        map['scomLicenseType'],
        pulumi.decodeString,
      ),
      sqlServerLicenseType: pulumi.decodeOptionalInput(
        map['sqlServerLicenseType'],
        pulumi.decodeString,
      ),
      windowsServerLicenseType: pulumi.decodeOptionalInput(
        map['windowsServerLicenseType'],
        pulumi.decodeString,
      ),
    );
  }
}
