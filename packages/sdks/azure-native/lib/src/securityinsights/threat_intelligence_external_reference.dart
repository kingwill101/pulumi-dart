// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes external reference
class const ThreatIntelligenceExternalReference({
  /// External reference description
  final pulumi.Input<String?>? description,

  /// External reference ID
  final pulumi.Input<String?>? externalId,

  /// External reference hashes
  final pulumi.Input<Map<String, String>?>? hashes,

  /// External reference source name
  final pulumi.Input<String?>? sourceName,

  /// External reference URL
  final pulumi.Input<String?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'externalId': ?externalId,
      'hashes': ?hashes,
      'sourceName': ?sourceName,
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      externalId: pulumi.decodeOptionalInput(
        map['externalId'],
        pulumi.decodeString,
      ),
      hashes: pulumi.decodeOptionalInput(
        map['hashes'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      sourceName: pulumi.decodeOptionalInput(
        map['sourceName'],
        pulumi.decodeString,
      ),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}
