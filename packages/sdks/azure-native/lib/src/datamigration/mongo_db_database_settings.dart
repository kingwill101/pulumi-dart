// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mongo_db_collection_settings.dart';

/// Describes how an individual MongoDB database should be migrated
class const MongoDbDatabaseSettings({
  /// The collections on the source database to migrate to the target. The keys are the unqualified names of the collections.
  required final pulumi.Input<Map<String, MongoDbCollectionSettings>>
  collections,

  /// The RUs that should be configured on a CosmosDB target, or null to use the default, or 0 if throughput should not be provisioned for the database. This has no effect on non-CosmosDB targets.
  final pulumi.Input<int?>? targetRUs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collections':
          pulumi.Input.mapInputValue<
            Map<String, MongoDbCollectionSettings>,
            Map<String, Map<String, dynamic>>
          >(
            collections,
            (value) =>
                pulumi.Input.encodeMapValues<
                  MongoDbCollectionSettings,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'targetRUs': ?targetRUs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collections: pulumi.decodeInput(
        map['collections'],
        (value) =>
            pulumi.decodeObjectMap(value, MongoDbCollectionSettings.fromMap),
      ),
      targetRUs: pulumi.decodeOptionalInput(map['targetRUs'], pulumi.decodeInt),
    );
  }
}
