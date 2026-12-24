// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of a run argument.
class ArgumentResponse {
  /// Flag to indicate whether the argument represents a secret and want to be removed from build logs.
  final pulumi.Input<bool?>? isSecret;

  /// The name of the argument.
  final pulumi.Input<String> name;

  /// The value of the argument.
  final pulumi.Input<String> value;

  /// Creates a new [ArgumentResponse].
  /// [isSecret] Flag to indicate whether the argument represents a secret and want to be removed from build logs.
  /// [name] The name of the argument.
  /// [value] The value of the argument.
  new({pulumi.Input<bool?>? isSecret, required this.name, required this.value})
    : isSecret = isSecret ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isSecret': ?isSecret,
      'name': name,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isSecret: pulumi.decodeOptionalInput(map['isSecret'], pulumi.decodeBool),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
