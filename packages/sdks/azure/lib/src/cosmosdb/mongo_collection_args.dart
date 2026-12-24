// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mongo_collection_autoscale_settings.dart';
import 'mongo_collection_index.dart';

/// {@template pulumi_cosmosdb_mongo_collection_mongo_collection_args_doc}
/// The set of arguments for MongoCollection.
/// {@endtemplate}
/// {@macro pulumi_cosmosdb_mongo_collection_mongo_collection_args_doc}
class const MongoCollectionArgs({
  /// The name of the Cosmos DB Account in which the Cosmos DB Mongo Collection is created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> accountName,

  /// The default time to live of Analytical Storage for this Mongo Collection. If present and the value is set to `-1`, it is equal to infinity, and items don’t expire by default. If present and the value is set to some number `n` – items will expire `n` seconds after their last modified time.
  final pulumi.Input<int?>? analyticalStorageTtl,

  /// An `autoscaleSettings` block as defined below. This must be set upon database creation otherwise it cannot be updated without a manual terraform destroy-apply.
  ///
  /// &gt; **Note:** Switching between autoscale and manual throughput is not supported via this provider and must be completed via the Azure Portal and refreshed.
  final pulumi.Input<MongoCollectionAutoscaleSettings?>? autoscaleSettings,

  /// The name of the Cosmos DB Mongo Database in which the Cosmos DB Mongo Collection is created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> databaseName,

  /// The default Time To Live in seconds. If the value is `-1`, items are not automatically expired.
  final pulumi.Input<int?>? defaultTtlSeconds,

  /// One or more `index` blocks as defined below.
  final pulumi.Input<List<MongoCollectionIndex>?>? indices,

  /// Specifies the name of the Cosmos DB Mongo Collection. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the resource group in which the Cosmos DB Mongo Collection is created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the key to partition on for sharding. There must not be any other unique index keys. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? shardKey,

  /// The throughput of the MongoDB collection (RU/s). Must be set in increments of `100`. The minimum value is `400`. This must be set upon database creation otherwise it cannot be updated without a manual terraform destroy-apply.
  final pulumi.Input<int?>? throughput,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'analyticalStorageTtl': ?analyticalStorageTtl,
      'autoscaleSettings':
          ?pulumi.Input.mapOptionalInputValue<
            MongoCollectionAutoscaleSettings,
            Map<String, dynamic>
          >(autoscaleSettings, (value) => value.toMap()),
      'databaseName': databaseName,
      'defaultTtlSeconds': ?defaultTtlSeconds,
      'indices':
          ?pulumi.Input.mapOptionalInputValue<
            List<MongoCollectionIndex>,
            List<Map<String, dynamic>>
          >(
            indices,
            (value) =>
                pulumi.Input.encodeList<
                  MongoCollectionIndex,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'shardKey': ?shardKey,
      'throughput': ?throughput,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      analyticalStorageTtl: pulumi.decodeOptionalInput(
        map['analyticalStorageTtl'],
        pulumi.decodeInt,
      ),
      autoscaleSettings: pulumi.decodeOptionalObjectInput(
        map['autoscaleSettings'],
        MongoCollectionAutoscaleSettings.fromMap,
      ),
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      defaultTtlSeconds: pulumi.decodeOptionalInput(
        map['defaultTtlSeconds'],
        pulumi.decodeInt,
      ),
      indices: pulumi.decodeOptionalInput(
        map['indices'],
        (value) => pulumi.decodeObjectList(value, MongoCollectionIndex.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      shardKey: pulumi.decodeOptionalInput(
        map['shardKey'],
        pulumi.decodeString,
      ),
      throughput: pulumi.decodeOptionalInput(
        map['throughput'],
        pulumi.decodeInt,
      ),
    );
  }
}
