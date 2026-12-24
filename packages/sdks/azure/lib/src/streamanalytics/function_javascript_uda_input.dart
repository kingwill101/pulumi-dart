// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FunctionJavascriptUdaInput({
  /// Is this input parameter a configuration parameter? Defaults to `false`.
  final pulumi.Input<bool?>? configurationParameter,

  /// The input data type of this JavaScript Function. Possible values include `any`, `array`, `bigint`, `datetime`, `float`, `nvarchar(max)` and `record`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationParameter': ?configurationParameter,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationParameter: pulumi.decodeOptionalInput(
        map['configurationParameter'],
        pulumi.decodeBool,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
