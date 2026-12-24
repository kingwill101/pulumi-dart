// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ManagedFolderRapidCacheConfigPolicy({
  /// The ingest-on-write policy for objects in the managed folder. When
  /// set to `enabled`, objects are automatically ingested into the cache
  /// when they are written to the managed folder.
  /// Possible values: ["enabled", "unspecified"]
  final pulumi.Input<String?>? ingestOnWrite,

  /// The unique identifier of the rapid cache.
  required final pulumi.Input<String> rapidCacheId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ingestOnWrite': ?ingestOnWrite,
      'rapidCacheId': rapidCacheId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ingestOnWrite: pulumi.decodeOptionalInput(
        map['ingestOnWrite'],
        pulumi.decodeString,
      ),
      rapidCacheId: pulumi.decodeInput(
        map['rapidCacheId'],
        pulumi.decodeString,
      ),
    );
  }
}
