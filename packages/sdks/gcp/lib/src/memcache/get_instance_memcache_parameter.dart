// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetInstanceMemcacheParameter({
  /// This is a unique ID associated with this set of parameters.
  required final pulumi.Input<String> id,

  /// User-defined set of parameters to use in the memcache process.
  required final pulumi.Input<Map<String, String>> params,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id, 'params': params};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      params: pulumi.decodeInput(
        map['params'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
