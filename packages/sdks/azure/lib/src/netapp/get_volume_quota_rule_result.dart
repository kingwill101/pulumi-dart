// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getVolumeQuotaRule.
class const GetVolumeQuotaRuleResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The Azure Region where the Volume Quota Rule exists.
  final String? location,
  final String? name,

  /// The quota size in kibibytes.
  final int? quotaSizeInKib,

  /// The quota Target.
  final String? quotaTarget,

  /// The quota type.
  final String? quotaType,
  final String? volumeId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'quotaSizeInKib': ?quotaSizeInKib,
      'quotaTarget': ?quotaTarget,
      'quotaType': ?quotaType,
      'volumeId': ?volumeId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      quotaSizeInKib: pulumi.decodeOptional(
        map['quotaSizeInKib'],
        pulumi.decodeInt,
      ),
      quotaTarget: pulumi.decodeOptional(
        map['quotaTarget'],
        pulumi.decodeString,
      ),
      quotaType: pulumi.decodeOptional(map['quotaType'], pulumi.decodeString),
      volumeId: pulumi.decodeOptional(map['volumeId'], pulumi.decodeString),
    );
  }
}
