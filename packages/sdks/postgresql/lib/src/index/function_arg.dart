// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FunctionArg({
  /// An expression to be used as default value if the parameter is not specified.
  final pulumi.Input<String?>? default_,

  /// Can be one of IN, INOUT, OUT, or VARIADIC. Default is IN.
  final pulumi.Input<String?>? mode,

  /// The name of the argument.
  final pulumi.Input<String?>? name,

  /// The type of the argument.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'default': ?default_,
      'mode': ?mode,
      'name': ?name,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      default_: pulumi.decodeOptionalInput(map['default'], pulumi.decodeString),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
