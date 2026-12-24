// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MemcacheParametersResponseMemcacheV1beta2({
  /// User defined set of parameters to use in the memcached process.
  required final pulumi.Input<Map<String, String>> params,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'params': params};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      params: pulumi.decodeInput(
        map['params'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
