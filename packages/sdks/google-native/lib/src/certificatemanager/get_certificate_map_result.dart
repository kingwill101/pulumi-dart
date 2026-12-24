// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gclb_target_response.dart';

/// Result data returned by getCertificateMap.
class const GetCertificateMapResult({
  /// The creation timestamp of a Certificate Map.
  final String? createTime,

  /// One or more paragraphs of text description of a certificate map.
  final String? description,

  /// A list of GCLB targets that use this Certificate Map. A Target Proxy is only present on this list if it's attached to a Forwarding Rule.
  final List<GclbTargetResponse>? gclbTargets,

  /// Set of labels associated with a Certificate Map.
  final Map<String, String>? labels,

  /// A user-defined name of the Certificate Map. Certificate Map names must be unique globally and match pattern `projects/*/locations/*/certificateMaps/*`.
  final String? name,

  /// The update timestamp of a Certificate Map.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'description': ?description,
      'gclbTargets': ?switch (gclbTargets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GclbTargetResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'labels': ?labels,
      'name': ?name,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      gclbTargets: pulumi.decodeOptional(
        map['gclbTargets'],
        (value) => pulumi.decodeObjectList(value, GclbTargetResponse.fromMap),
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
