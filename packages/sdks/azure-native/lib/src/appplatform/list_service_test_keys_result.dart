// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listServiceTestKeys.
class const ListServiceTestKeysResult({
  /// Indicates whether the test endpoint feature enabled or not
  final bool? enabled,

  /// Primary key
  final String? primaryKey,

  /// Primary test endpoint
  final String? primaryTestEndpoint,

  /// Secondary key
  final String? secondaryKey,

  /// Secondary test endpoint
  final String? secondaryTestEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'primaryKey': ?primaryKey,
      'primaryTestEndpoint': ?primaryTestEndpoint,
      'secondaryKey': ?secondaryKey,
      'secondaryTestEndpoint': ?secondaryTestEndpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      primaryKey: pulumi.decodeOptional(map['primaryKey'], pulumi.decodeString),
      primaryTestEndpoint: pulumi.decodeOptional(
        map['primaryTestEndpoint'],
        pulumi.decodeString,
      ),
      secondaryKey: pulumi.decodeOptional(
        map['secondaryKey'],
        pulumi.decodeString,
      ),
      secondaryTestEndpoint: pulumi.decodeOptional(
        map['secondaryTestEndpoint'],
        pulumi.decodeString,
      ),
    );
  }
}
