// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Cosmos DB MongoDB collection index options
class const MongoIndexOptionsResponse({
  /// Expire after seconds
  final pulumi.Input<int?>? expireAfterSeconds,

  /// Is unique or not
  final pulumi.Input<bool?>? unique,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expireAfterSeconds': ?expireAfterSeconds,
      'unique': ?unique,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expireAfterSeconds: pulumi.decodeOptionalInput(
        map['expireAfterSeconds'],
        pulumi.decodeInt,
      ),
      unique: pulumi.decodeOptionalInput(map['unique'], pulumi.decodeBool),
    );
  }
}
