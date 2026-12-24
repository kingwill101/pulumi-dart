// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'server_binding_type.dart';

class const ServerBinding({final pulumi.Input<ServerBindingType?>? type}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'type': ?pulumi.Input.mapOptionalInputValue<ServerBindingType, String>(
        type,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeEnumOptionalInput(
        map['type'],
        ServerBindingType.fromValue,
      ),
    );
  }
}
