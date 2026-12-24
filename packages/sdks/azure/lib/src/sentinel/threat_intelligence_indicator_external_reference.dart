// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ThreatIntelligenceIndicatorExternalReference({
  /// The description of the external reference of the Threat Intelligence Indicator.
  final pulumi.Input<String?>? description,

  /// The list of hashes of the external reference of the Threat Intelligence Indicator.
  final pulumi.Input<Map<String, String>?>? hashes,

  /// The ID of the Sentinel Threat Intelligence Indicator.
  final pulumi.Input<String?>? id,

  /// The source name of the external reference of the Threat Intelligence Indicator.
  final pulumi.Input<String?>? sourceName,

  /// The url of the external reference of the Threat Intelligence Indicator.
  final pulumi.Input<String?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'hashes': ?hashes,
      'id': ?id,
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
      hashes: pulumi.decodeOptionalInput(
        map['hashes'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      sourceName: pulumi.decodeOptionalInput(
        map['sourceName'],
        pulumi.decodeString,
      ),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}
