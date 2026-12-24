// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_function_connection_function_config_key_value_store_association.dart';

class const ConnectionFunctionConnectionFunctionConfig({
  /// Comment to describe the function.
  required final pulumi.Input<String> comment,

  /// Key value store associations. See `keyValueStoreAssociation` below.
  final pulumi.Input<
    ConnectionFunctionConnectionFunctionConfigKeyValueStoreAssociation?
  >?
  keyValueStoreAssociation,

  /// Runtime environment for the function. Valid values are `cloudfront-js-1.0` and `cloudfront-js-2.0`.
  required final pulumi.Input<String> runtime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'comment': comment,
      'keyValueStoreAssociation':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionFunctionConnectionFunctionConfigKeyValueStoreAssociation,
            Map<String, dynamic>
          >(keyValueStoreAssociation, (value) => value.toMap()),
      'runtime': runtime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      comment: pulumi.decodeInput(map['comment'], pulumi.decodeString),
      keyValueStoreAssociation: pulumi.decodeOptionalObjectInput(
        map['keyValueStoreAssociation'],
        ConnectionFunctionConnectionFunctionConfigKeyValueStoreAssociation
            .fromMap,
      ),
      runtime: pulumi.decodeInput(map['runtime'], pulumi.decodeString),
    );
  }
}
