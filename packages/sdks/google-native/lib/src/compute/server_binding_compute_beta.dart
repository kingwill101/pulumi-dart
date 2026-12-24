// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'server_binding_type_compute_beta.dart';

class const ServerBindingComputeBeta({
  final pulumi.Input<ServerBindingTypeComputeBeta?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'type':
          ?pulumi.Input.mapOptionalInputValue<
            ServerBindingTypeComputeBeta,
            String
          >(type, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeEnumOptionalInput(
        map['type'],
        ServerBindingTypeComputeBeta.fromValue,
      ),
    );
  }
}
