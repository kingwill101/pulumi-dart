// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IntegrationRuntimeSsisCatalogInfo({
  /// Administrator login name for the SQL Server.
  final pulumi.Input<String?>? administratorLogin,

  /// Administrator login password for the SQL Server.
  final pulumi.Input<String?>? administratorPassword,

  /// The dual standby Azure-SSIS Integration Runtime pair with SSISDB failover.
  final pulumi.Input<String?>? dualStandbyPairName,

  /// The name of SQL elastic pool where the database will be created for the SSIS catalog. Mutually exclusive with `pricingTier`.
  final pulumi.Input<String?>? elasticPoolName,

  /// Pricing tier for the database that will be created for the SSIS catalog. Valid values are: `Basic`, `S0`, `S1`, `S2`, `S3`, `S4`, `S6`, `S7`, `S9`, `S12`, `P1`, `P2`, `P4`, `P6`, `P11`, `P15`, `GP_S_Gen5_1`, `GP_S_Gen5_2`, `GP_S_Gen5_4`, `GP_S_Gen5_6`, `GP_S_Gen5_8`, `GP_S_Gen5_10`, `GP_S_Gen5_12`, `GP_S_Gen5_14`, `GP_S_Gen5_16`, `GP_S_Gen5_18`, `GP_S_Gen5_20`, `GP_S_Gen5_24`, `GP_S_Gen5_32`, `GP_S_Gen5_40`, `GP_Gen5_2`, `GP_Gen5_4`, `GP_Gen5_6`, `GP_Gen5_8`, `GP_Gen5_10`, `GP_Gen5_12`, `GP_Gen5_14`, `GP_Gen5_16`, `GP_Gen5_18`, `GP_Gen5_20`, `GP_Gen5_24`, `GP_Gen5_32`, `GP_Gen5_40`, `GP_Gen5_80`, `BC_Gen5_2`, `BC_Gen5_4`, `BC_Gen5_6`, `BC_Gen5_8`, `BC_Gen5_10`, `BC_Gen5_12`, `BC_Gen5_14`, `BC_Gen5_16`, `BC_Gen5_18`, `BC_Gen5_20`, `BC_Gen5_24`, `BC_Gen5_32`, `BC_Gen5_40`, `BC_Gen5_80`, `HS_Gen5_2`, `HS_Gen5_4`, `HS_Gen5_6`, `HS_Gen5_8`, `HS_Gen5_10`, `HS_Gen5_12`, `HS_Gen5_14`, `HS_Gen5_16`, `HS_Gen5_18`, `HS_Gen5_20`, `HS_Gen5_24`, `HS_Gen5_32`, `HS_Gen5_40` and `HS_Gen5_80`. Mutually exclusive with `elasticPoolName`.
  final pulumi.Input<String?>? pricingTier,

  /// The endpoint of an Azure SQL Server that will be used to host the SSIS catalog.
  required final pulumi.Input<String> serverEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administratorLogin': ?administratorLogin,
      'administratorPassword': ?administratorPassword,
      'dualStandbyPairName': ?dualStandbyPairName,
      'elasticPoolName': ?elasticPoolName,
      'pricingTier': ?pricingTier,
      'serverEndpoint': serverEndpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      administratorLogin: pulumi.decodeOptionalInput(
        map['administratorLogin'],
        pulumi.decodeString,
      ),
      administratorPassword: pulumi.decodeOptionalInput(
        map['administratorPassword'],
        pulumi.decodeString,
      ),
      dualStandbyPairName: pulumi.decodeOptionalInput(
        map['dualStandbyPairName'],
        pulumi.decodeString,
      ),
      elasticPoolName: pulumi.decodeOptionalInput(
        map['elasticPoolName'],
        pulumi.decodeString,
      ),
      pricingTier: pulumi.decodeOptionalInput(
        map['pricingTier'],
        pulumi.decodeString,
      ),
      serverEndpoint: pulumi.decodeInput(
        map['serverEndpoint'],
        pulumi.decodeString,
      ),
    );
  }
}
