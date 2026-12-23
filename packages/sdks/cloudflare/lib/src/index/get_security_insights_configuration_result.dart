// ignore_for_file: unused_element, unnecessary_cast


/// Result data returned by getSecurityInsightsConfiguration.
class GetSecurityInsightsConfigurationResult {
  /// Identifier.
  final String? accountId;
  /// Identifier.
  final String? id;
  /// Whether on-demand and scheduled scans are enabled for the account.
  final bool? scansEnabled;

  /// Creates a new [GetSecurityInsightsConfigurationResult].
  /// [accountId] Identifier.
  /// [id] Identifier.
  /// [scansEnabled] Whether on-demand and scheduled scans are enabled for the account.
  const GetSecurityInsightsConfigurationResult({
    this.accountId,
    this.id,
    this.scansEnabled,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'id': ?id,
      'scansEnabled': ?scansEnabled,
    };
  }

  factory GetSecurityInsightsConfigurationResult.fromMap(Map<String, dynamic> map) {
    return GetSecurityInsightsConfigurationResult(
      accountId: (() { final guardedValue = map['accountId']; if (guardedValue == null) return null; return guardedValue as String; })(),
      id: (() { final guardedValue = map['id']; if (guardedValue == null) return null; return guardedValue as String; })(),
      scansEnabled: (() { final guardedValue = map['scansEnabled']; if (guardedValue == null) return null; return guardedValue as bool; })(),
    );
  }
}
