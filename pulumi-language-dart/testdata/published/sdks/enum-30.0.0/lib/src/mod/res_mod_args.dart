import 'package:pulumi/pulumi.dart' as pulumi;

import 'int_enum_mod.dart';
import 'string_enum_mod.dart';

/// {@template pulumi_mod_res_mod_args_doc}
/// The set of arguments for Res.
/// {@endtemplate}
/// {@macro pulumi_mod_res_mod_args_doc}
class const ResModArgs({
  final pulumi.Input<IntEnumMod?>? intEnum,
  final pulumi.Input<StringEnumMod?>? stringEnum,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'intEnum': ?pulumi.Input.mapOptionalInputValue<IntEnumMod, int>(
        intEnum,
        (value) => value.wireValue,
      ),
      'stringEnum': ?pulumi.Input.mapOptionalInputValue<StringEnumMod, String>(
        stringEnum,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      intEnum: pulumi.decodeEnumOptionalInput(
        map['intEnum'],
        IntEnumMod.fromValue,
      ),
      stringEnum: pulumi.decodeEnumOptionalInput(
        map['stringEnum'],
        StringEnumMod.fromValue,
      ),
    );
  }
}
