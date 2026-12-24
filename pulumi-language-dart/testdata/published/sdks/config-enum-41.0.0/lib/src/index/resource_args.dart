// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'my_enum.dart';

/// {@template pulumi_index_resource_args_doc}
/// The set of arguments for Resource.
/// {@endtemplate}
/// {@macro pulumi_index_resource_args_doc}
class const ResourceArgs({
  required final pulumi.Input<MyEnum> theEnum,
  required final pulumi.Input<String> theString,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'theEnum': pulumi.Input.mapInputValue<MyEnum, String>(theEnum, (value) => value.wireValue),
      'theString': theString,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      theEnum: pulumi.decodeEnumInput(map['theEnum'], MyEnum.fromValue),
      theString: pulumi.decodeInput(map['theString'], pulumi.decodeString),
    );
  }
}
