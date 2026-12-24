// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies configuration of a redis module
class const ModuleResponse({
  /// Configuration options for the module, e.g. 'ERROR_RATE 0.01 INITIAL_SIZE 400'.
  final pulumi.Input<String?>? args,

  /// The name of the module, e.g. 'RedisBloom', 'RediSearch', 'RedisTimeSeries'
  required final pulumi.Input<String> name,

  /// The version of the module, e.g. '1.0'.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'args': ?args, 'name': name, 'version': version};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      args: pulumi.decodeOptionalInput(map['args'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
