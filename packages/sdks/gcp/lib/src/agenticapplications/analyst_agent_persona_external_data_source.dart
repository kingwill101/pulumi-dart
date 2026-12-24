// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AnalystAgentPersonaExternalDataSource({
  /// Configurations for the AirQuality external data source.
  final pulumi.Input<Map<String, dynamic>?>? airQuality,

  /// Configurations for the BureauLaborStatistics external data source.
  final pulumi.Input<Map<String, dynamic>?>? bureauLaborStatistics,

  /// Configurations for the Coindesk external data source.
  final pulumi.Input<Map<String, dynamic>?>? coindesk,

  /// Whether this external data source is enabled for the current analysis.
  required final pulumi.Input<bool> enabled,

  /// Configurations for the Finnhub external data source.
  final pulumi.Input<Map<String, dynamic>?>? finnhub,

  /// Configurations for the Fred external data source.
  final pulumi.Input<Map<String, dynamic>?>? fred,

  /// Configurations for the SecEdgar external data source.
  final pulumi.Input<Map<String, dynamic>?>? secEdgar,

  /// The name of the external data source, used for custom org policy
  /// evaluation. Output-only (populated automatically with the selection case
  /// name).
  final pulumi.Input<String?>? selectionName,

  /// Configurations for the TreasurySecuritiesAuctions external data source.
  final pulumi.Input<Map<String, dynamic>?>? treasurySecuritiesAuctions,

  /// Configurations for the USDA external data source.
  final pulumi.Input<Map<String, dynamic>?>? usda,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'airQuality': ?airQuality,
      'bureauLaborStatistics': ?bureauLaborStatistics,
      'coindesk': ?coindesk,
      'enabled': enabled,
      'finnhub': ?finnhub,
      'fred': ?fred,
      'secEdgar': ?secEdgar,
      'selectionName': ?selectionName,
      'treasurySecuritiesAuctions': ?treasurySecuritiesAuctions,
      'usda': ?usda,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      airQuality: pulumi.decodeOptionalInput(
        map['airQuality'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      bureauLaborStatistics: pulumi.decodeOptionalInput(
        map['bureauLaborStatistics'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      coindesk: pulumi.decodeOptionalInput(
        map['coindesk'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      finnhub: pulumi.decodeOptionalInput(
        map['finnhub'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      fred: pulumi.decodeOptionalInput(
        map['fred'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      secEdgar: pulumi.decodeOptionalInput(
        map['secEdgar'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      selectionName: pulumi.decodeOptionalInput(
        map['selectionName'],
        pulumi.decodeString,
      ),
      treasurySecuritiesAuctions: pulumi.decodeOptionalInput(
        map['treasurySecuritiesAuctions'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      usda: pulumi.decodeOptionalInput(
        map['usda'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
