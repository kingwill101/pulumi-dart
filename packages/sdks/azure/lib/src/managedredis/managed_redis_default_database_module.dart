// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ManagedRedisDefaultDatabaseModule({
  /// Configuration options for the module (e.g. `ERROR_RATE 0.00 INITIAL_SIZE 400`).
  ///
  /// &gt; **Note:** Changing `args` forces database recreation. Data will be lost and Managed Redis will be unavailable during the operation.
  ///
  /// &gt; **Note:** Only `RediSearch` and `RedisJSON` modules are allowed with geo-replication.
  final pulumi.Input<String?>? args,

  /// The name which should be used for this module. Possible values are `RedisBloom`, `RedisTimeSeries`, `RediSearch` and `RedisJSON`.
  ///
  /// &gt; **Note:** Changing `name` forces database recreation. Data will be lost and Managed Redis will be unavailable during the operation.
  required final pulumi.Input<String> name,

  /// Version of the module to be used.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'args': ?args, 'name': name, 'version': ?version};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      args: pulumi.decodeOptionalInput(map['args'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
