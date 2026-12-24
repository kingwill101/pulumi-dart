// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mongo_index_keys_response.dart';
import 'mongo_index_options_response.dart';

/// Cosmos DB MongoDB collection index key
class const MongoIndexResponse({
  /// Cosmos DB MongoDB collection index keys
  final pulumi.Input<MongoIndexKeysResponse?>? key,

  /// Cosmos DB MongoDB collection index key options
  final pulumi.Input<MongoIndexOptionsResponse?>? options,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'key':
          ?pulumi.Input.mapOptionalInputValue<
            MongoIndexKeysResponse,
            Map<String, dynamic>
          >(key, (value) => value.toMap()),
      'options':
          ?pulumi.Input.mapOptionalInputValue<
            MongoIndexOptionsResponse,
            Map<String, dynamic>
          >(options, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeOptionalObjectInput(
        map['key'],
        MongoIndexKeysResponse.fromMap,
      ),
      options: pulumi.decodeOptionalObjectInput(
        map['options'],
        MongoIndexOptionsResponse.fromMap,
      ),
    );
  }
}
