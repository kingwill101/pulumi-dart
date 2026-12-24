// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'server_binding_type_compute_v1.dart';

class const ServerBindingComputeV1({
  final pulumi.Input<ServerBindingTypeComputeV1?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'type':
          ?pulumi.Input.mapOptionalInputValue<
            ServerBindingTypeComputeV1,
            String
          >(type, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeEnumOptionalInput(
        map['type'],
        ServerBindingTypeComputeV1.fromValue,
      ),
    );
  }
}
