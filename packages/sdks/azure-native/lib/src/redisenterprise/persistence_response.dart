// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Persistence-related configuration for the Redis Enterprise database
class const PersistenceResponse({
  /// Sets whether AOF is enabled. Note that at most one of AOF or RDB persistence may be enabled.
  final pulumi.Input<bool?>? aofEnabled,

  /// Sets the frequency at which data is written to disk. Defaults to '1s', meaning 'every second'. Note that the 'always' setting is deprecated, because of its performance impact.
  final pulumi.Input<String?>? aofFrequency,

  /// Sets whether RDB is enabled. Note that at most one of AOF or RDB persistence may be enabled.
  final pulumi.Input<bool?>? rdbEnabled,

  /// Sets the frequency at which a snapshot of the database is created.
  final pulumi.Input<String?>? rdbFrequency,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aofEnabled': ?aofEnabled,
      'aofFrequency': ?aofFrequency,
      'rdbEnabled': ?rdbEnabled,
      'rdbFrequency': ?rdbFrequency,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aofEnabled: pulumi.decodeOptionalInput(
        map['aofEnabled'],
        pulumi.decodeBool,
      ),
      aofFrequency: pulumi.decodeOptionalInput(
        map['aofFrequency'],
        pulumi.decodeString,
      ),
      rdbEnabled: pulumi.decodeOptionalInput(
        map['rdbEnabled'],
        pulumi.decodeBool,
      ),
      rdbFrequency: pulumi.decodeOptionalInput(
        map['rdbFrequency'],
        pulumi.decodeString,
      ),
    );
  }
}
