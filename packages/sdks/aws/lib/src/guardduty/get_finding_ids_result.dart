// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getFindingIds.
class const GetFindingIdsResult({
  final String? detectorId,

  /// List of finding IDs for the specified detector.
  final List<String>? findingIds,

  /// Whether findings are present for the specified detector.
  final bool? hasFindings,
  final String? id,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'detectorId': ?detectorId,
      'findingIds': ?findingIds,
      'hasFindings': ?hasFindings,
      'id': ?id,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      detectorId: pulumi.decodeOptional(map['detectorId'], pulumi.decodeString),
      findingIds: pulumi.decodeOptional(
        map['findingIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      hasFindings: pulumi.decodeOptional(map['hasFindings'], pulumi.decodeBool),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
