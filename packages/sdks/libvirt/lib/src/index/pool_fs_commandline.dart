// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pool_fs_commandline_option.dart';

class const PoolFsCommandline({
  final pulumi.Input<List<PoolFsCommandlineOption>?>? options,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'options':
          ?pulumi.Input.mapOptionalInputValue<
            List<PoolFsCommandlineOption>,
            List<Map<String, dynamic>>
          >(
            options,
            (value) =>
                pulumi.Input.encodeList<
                  PoolFsCommandlineOption,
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
            pulumi.decodeObjectList(value, PoolFsCommandlineOption.fromMap),
      ),
    );
  }
}
