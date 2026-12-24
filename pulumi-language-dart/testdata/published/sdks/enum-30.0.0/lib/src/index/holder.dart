// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'int_enum.dart';
import 'string_enum.dart';

class const Holder({
  final pulumi.Input<StringEnum?>? color,
  final pulumi.Input<IntEnum?>? size,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'color': ?pulumi.Input.mapOptionalInputValue<StringEnum, String>(color, (value) => value.wireValue),
      'size': ?pulumi.Input.mapOptionalInputValue<IntEnum, int>(size, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      color: pulumi.decodeEnumOptionalInput(map['color'], StringEnum.fromValue),
      size: pulumi.decodeEnumOptionalInput(map['size'], IntEnum.fromValue),
    );
  }
}
