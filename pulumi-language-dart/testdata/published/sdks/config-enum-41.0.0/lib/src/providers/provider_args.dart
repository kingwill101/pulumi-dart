// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import '../index/my_enum.dart';

/// {@template pulumi_providers_provider_args_doc}
/// The set of arguments for Provider.
/// {@endtemplate}
/// {@macro pulumi_providers_provider_args_doc}
class const ProviderArgs({
  required final pulumi.Input<MyEnum> aEnum,
  required final pulumi.Input<String> aString,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aEnum': pulumi.Input.mapInputValue<MyEnum, String>(aEnum, (value) => value.wireValue),
      'aString': aString,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aEnum: pulumi.decodeEnumInput(map['aEnum'], MyEnum.fromValue),
      aString: pulumi.decodeInput(map['aString'], pulumi.decodeString),
    );
  }
}
