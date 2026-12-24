// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'secure_string.dart';

/// Catalog information for managed dedicated integration runtime.
class const IntegrationRuntimeSsisCatalogInfo({
  /// The password of the administrator user account of the catalog database.
  final pulumi.Input<SecureString?>? catalogAdminPassword,

  /// The administrator user name of catalog database.
  final pulumi.Input<String?>? catalogAdminUserName,

  /// The pricing tier for the catalog database. The valid values could be found in https://azure.microsoft.com/en-us/pricing/details/sql-database/
  final pulumi.Input<dynamic>? catalogPricingTier,

  /// The catalog database server URL.
  final pulumi.Input<String?>? catalogServerEndpoint,

  /// The dual standby pair name of Azure-SSIS Integration Runtimes to support SSISDB failover.
  final pulumi.Input<String?>? dualStandbyPairName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogAdminPassword':
          ?pulumi.Input.mapOptionalInputValue<
            SecureString,
            Map<String, dynamic>
          >(catalogAdminPassword, (value) => value.toMap()),
      'catalogAdminUserName': ?catalogAdminUserName,
      'catalogPricingTier': ?catalogPricingTier,
      'catalogServerEndpoint': ?catalogServerEndpoint,
      'dualStandbyPairName': ?dualStandbyPairName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogAdminPassword: pulumi.decodeOptionalObjectInput(
        map['catalogAdminPassword'],
        SecureString.fromMap,
      ),
      catalogAdminUserName: pulumi.decodeOptionalInput(
        map['catalogAdminUserName'],
        pulumi.decodeString,
      ),
      catalogPricingTier: pulumi.decodeOptionalInput(
        map['catalogPricingTier'],
        (value) => value,
      ),
      catalogServerEndpoint: pulumi.decodeOptionalInput(
        map['catalogServerEndpoint'],
        pulumi.decodeString,
      ),
      dualStandbyPairName: pulumi.decodeOptionalInput(
        map['dualStandbyPairName'],
        pulumi.decodeString,
      ),
    );
  }
}
