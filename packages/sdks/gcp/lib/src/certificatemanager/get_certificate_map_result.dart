// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_certificate_map_gclb_target.dart';

/// Result data returned by getCertificateMap.
class const GetCertificateMapResult({
  final String? createTime,
  final String? deletionPolicy,
  final String? description,
  final Map<String, String>? effectiveLabels,
  final List<GetCertificateMapGclbTarget>? gclbTargets,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final Map<String, String>? labels,
  final String? name,
  final String? project,
  final Map<String, String>? pulumiLabels,
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'effectiveLabels': ?effectiveLabels,
      'gclbTargets': ?switch (gclbTargets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCertificateMapGclbTarget,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'labels': ?labels,
      'name': ?name,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptional(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      gclbTargets: pulumi.decodeOptional(
        map['gclbTargets'],
        (value) =>
            pulumi.decodeObjectList(value, GetCertificateMapGclbTarget.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptional(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
