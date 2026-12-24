// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mongo_index_keys.dart';
import 'mongo_index_options.dart';

/// Cosmos DB MongoDB collection index key
class const MongoIndex({
  /// Cosmos DB MongoDB collection index keys
  final pulumi.Input<MongoIndexKeys?>? key,

  /// Cosmos DB MongoDB collection index key options
  final pulumi.Input<MongoIndexOptions?>? options,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'key':
          ?pulumi.Input.mapOptionalInputValue<
            MongoIndexKeys,
            Map<String, dynamic>
          >(key, (value) => value.toMap()),
      'options':
          ?pulumi.Input.mapOptionalInputValue<
            MongoIndexOptions,
            Map<String, dynamic>
          >(options, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeOptionalObjectInput(map['key'], MongoIndexKeys.fromMap),
      options: pulumi.decodeOptionalObjectInput(
        map['options'],
        MongoIndexOptions.fromMap,
      ),
    );
  }
}
