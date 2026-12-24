// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'json_web_key.dart';

class const JsonWebKeySet({
  /// The value of the "keys" parameter is an array of JWK values.  By
  /// default, the order of the JWK values within the array does not imply
  /// an order of preference among them, although applications of JWK Sets
  /// can choose to assign a meaning to the order for their purposes, if
  /// desired.
  final pulumi.Input<List<JsonWebKey>?>? keys,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keys':
          ?pulumi.Input.mapOptionalInputValue<
            List<JsonWebKey>,
            List<Map<String, dynamic>>
          >(
            keys,
            (value) =>
                pulumi.Input.encodeList<JsonWebKey, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keys: pulumi.decodeOptionalInput(
        map['keys'],
        (value) => pulumi.decodeObjectList(value, JsonWebKey.fromMap),
      ),
    );
  }
}
