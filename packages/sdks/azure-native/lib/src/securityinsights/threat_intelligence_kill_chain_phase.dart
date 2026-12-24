// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes threat kill chain phase entity
class const ThreatIntelligenceKillChainPhase({
  /// Kill chainName name
  final pulumi.Input<String?>? killChainName,

  /// Phase name
  final pulumi.Input<String?>? phaseName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'killChainName': ?killChainName,
      'phaseName': ?phaseName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      killChainName: pulumi.decodeOptionalInput(
        map['killChainName'],
        pulumi.decodeString,
      ),
      phaseName: pulumi.decodeOptionalInput(
        map['phaseName'],
        pulumi.decodeString,
      ),
    );
  }
}
