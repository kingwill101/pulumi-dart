// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mongo_db_connection_info_response.dart';
import 'mongo_db_database_settings_response.dart';
import 'mongo_db_throttling_settings_response.dart';

/// Describes how a MongoDB data migration should be performed
class const MongoDbMigrationSettingsResponse({
  /// The RU limit on a CosmosDB target that collections will be temporarily increased to (if lower) during the initial copy of a migration, from 10,000 to 1,000,000, or 0 to use the default boost (which is generally the maximum), or null to not boost the RUs. This setting has no effect on non-CosmosDB targets.
  final pulumi.Input<int?>? boostRUs,

  /// The databases on the source cluster to migrate to the target. The keys are the names of the databases.
  required final pulumi.Input<Map<String, MongoDbDatabaseSettingsResponse>>
  databases,

  /// Describes how changes will be replicated from the source to the target. The default is OneTime.
  final pulumi.Input<String?>? replication,

  /// Settings used to connect to the source cluster
  required final pulumi.Input<MongoDbConnectionInfoResponse> source,

  /// Settings used to connect to the target cluster
  required final pulumi.Input<MongoDbConnectionInfoResponse> target,

  /// Settings used to limit the resource usage of the migration
  final pulumi.Input<MongoDbThrottlingSettingsResponse?>? throttling,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'boostRUs': ?boostRUs,
      'databases':
          pulumi.Input.mapInputValue<
            Map<String, MongoDbDatabaseSettingsResponse>,
            Map<String, Map<String, dynamic>>
          >(
            databases,
            (value) =>
                pulumi.Input.encodeMapValues<
                  MongoDbDatabaseSettingsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'replication': ?replication,
      'source':
          pulumi.Input.mapInputValue<
            MongoDbConnectionInfoResponse,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
      'target':
          pulumi.Input.mapInputValue<
            MongoDbConnectionInfoResponse,
            Map<String, dynamic>
          >(target, (value) => value.toMap()),
      'throttling':
          ?pulumi.Input.mapOptionalInputValue<
            MongoDbThrottlingSettingsResponse,
            Map<String, dynamic>
          >(throttling, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      boostRUs: pulumi.decodeOptionalInput(map['boostRUs'], pulumi.decodeInt),
      databases: pulumi.decodeInput(
        map['databases'],
        (value) => pulumi.decodeObjectMap(
          value,
          MongoDbDatabaseSettingsResponse.fromMap,
        ),
      ),
      replication: pulumi.decodeOptionalInput(
        map['replication'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeObjectInput(
        map['source'],
        MongoDbConnectionInfoResponse.fromMap,
      ),
      target: pulumi.decodeObjectInput(
        map['target'],
        MongoDbConnectionInfoResponse.fromMap,
      ),
      throttling: pulumi.decodeOptionalObjectInput(
        map['throttling'],
        MongoDbThrottlingSettingsResponse.fromMap,
      ),
    );
  }
}
