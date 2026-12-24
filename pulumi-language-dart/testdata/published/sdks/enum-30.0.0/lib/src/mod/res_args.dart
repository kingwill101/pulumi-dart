import 'package:pulumi/pulumi.dart' as pulumi;

import 'int_enum.dart';
import 'string_enum.dart';

/// {@template pulumi_mod_nested_res_args_doc}
/// The set of arguments for Res.
/// {@endtemplate}
/// {@macro pulumi_mod_nested_res_args_doc}
class const ResArgs({
  final pulumi.Input<IntEnum?>? intEnum,
  final pulumi.Input<StringEnum?>? stringEnum,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'intEnum': ?pulumi.Input.mapOptionalInputValue<IntEnum, int>(
        intEnum,
        (value) => value.wireValue,
      ),
      'stringEnum': ?pulumi.Input.mapOptionalInputValue<StringEnum, String>(
        stringEnum,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      intEnum: pulumi.decodeEnumOptionalInput(
        map['intEnum'],
        IntEnum.fromValue,
      ),
      stringEnum: pulumi.decodeEnumOptionalInput(
        map['stringEnum'],
        StringEnum.fromValue,
      ),
    );
  }
}
