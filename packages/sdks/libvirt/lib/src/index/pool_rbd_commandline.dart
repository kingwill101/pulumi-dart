// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pool_rbd_commandline_option.dart';

class const PoolRbdCommandline({
  final pulumi.Input<List<PoolRbdCommandlineOption>?>? options,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'options':
          ?pulumi.Input.mapOptionalInputValue<
            List<PoolRbdCommandlineOption>,
            List<Map<String, dynamic>>
          >(
            options,
            (value) =>
                pulumi.Input.encodeList<
                  PoolRbdCommandlineOption,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      options: pulumi.decodeOptionalInput(
        map['options'],
        (value) =>
            pulumi.decodeObjectList(value, PoolRbdCommandlineOption.fromMap),
      ),
    );
  }
}
