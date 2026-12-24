// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_database_encryption_config.dart';

/// Result data returned by getDatabase.
class const GetDatabaseResult({
  final String? databaseDialect,
  final List<String>? ddls,
  final String? defaultTimeZone,
  final String? deletionPolicy,
  final bool? deletionProtection,
  final bool? enableDropProtection,
  final List<GetDatabaseEncryptionConfig>? encryptionConfigs,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? instance,
  final String? name,
  final String? project,
  final String? state,
  final String? versionRetentionPeriod,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseDialect': ?databaseDialect,
      'ddls': ?ddls,
      'defaultTimeZone': ?defaultTimeZone,
      'deletionPolicy': ?deletionPolicy,
      'deletionProtection': ?deletionProtection,
      'enableDropProtection': ?enableDropProtection,
      'encryptionConfigs': ?switch (encryptionConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDatabaseEncryptionConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'instance': ?instance,
      'name': ?name,
      'project': ?project,
      'state': ?state,
      'versionRetentionPeriod': ?versionRetentionPeriod,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseDialect: pulumi.decodeOptional(
        map['databaseDialect'],
        pulumi.decodeString,
      ),
      ddls: pulumi.decodeOptional(
        map['ddls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      defaultTimeZone: pulumi.decodeOptional(
        map['defaultTimeZone'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      deletionProtection: pulumi.decodeOptional(
        map['deletionProtection'],
        pulumi.decodeBool,
      ),
      enableDropProtection: pulumi.decodeOptional(
        map['enableDropProtection'],
        pulumi.decodeBool,
      ),
      encryptionConfigs: pulumi.decodeOptional(
        map['encryptionConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, GetDatabaseEncryptionConfig.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instance: pulumi.decodeOptional(map['instance'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      versionRetentionPeriod: pulumi.decodeOptional(
        map['versionRetentionPeriod'],
        pulumi.decodeString,
      ),
    );
  }
}
