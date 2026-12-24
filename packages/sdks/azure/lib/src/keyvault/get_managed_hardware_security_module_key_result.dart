// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getManagedHardwareSecurityModuleKey.
class const GetManagedHardwareSecurityModuleKeyResult({
  /// The EC Curve name of this Managed Hardware Security Module Key.
  final String? curve,
  final String? expirationDate,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A list of JSON web key operations assigned to this Managed Hardware Security Module Key
  final List<String>? keyOpts,

  /// Specifies the Size of this Managed Hardware Security Module Key.
  final int? keySize,

  /// Specifies the Key Type of this Managed Hardware Security Module Key
  final String? keyType,
  final String? managedHsmId,
  final String? name,
  final String? notBeforeDate,

  /// A mapping of tags assigned to this Managed Hardware Security Module Key.
  final Map<String, String>? tags,

  /// The current version of the Managed Hardware Security Module Key.
  final String? version,

  /// The versioned ID of the Managed Hardware Security Module Key.
  final String? versionedId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'curve': ?curve,
      'expirationDate': ?expirationDate,
      'id': ?id,
      'keyOpts': ?keyOpts,
      'keySize': ?keySize,
      'keyType': ?keyType,
      'managedHsmId': ?managedHsmId,
      'name': ?name,
      'notBeforeDate': ?notBeforeDate,
      'tags': ?tags,
      'version': ?version,
      'versionedId': ?versionedId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      curve: pulumi.decodeOptional(map['curve'], pulumi.decodeString),
      expirationDate: pulumi.decodeOptional(
        map['expirationDate'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      keyOpts: pulumi.decodeOptional(
        map['keyOpts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      keySize: pulumi.decodeOptional(map['keySize'], pulumi.decodeInt),
      keyType: pulumi.decodeOptional(map['keyType'], pulumi.decodeString),
      managedHsmId: pulumi.decodeOptional(
        map['managedHsmId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      notBeforeDate: pulumi.decodeOptional(
        map['notBeforeDate'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
      versionedId: pulumi.decodeOptional(
        map['versionedId'],
        pulumi.decodeString,
      ),
    );
  }
}
