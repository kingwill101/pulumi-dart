// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dump_flag.dart';

/// Dump flags definition.
class const DumpFlags({
  /// The flags for the initial dump.
  final pulumi.Input<List<DumpFlag>?>? dumpFlags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dumpFlags':
          ?pulumi.Input.mapOptionalInputValue<
            List<DumpFlag>,
            List<Map<String, dynamic>>
          >(
            dumpFlags,
            (value) => pulumi.Input.encodeList<DumpFlag, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dumpFlags: pulumi.decodeOptionalInput(
        map['dumpFlags'],
        (value) => pulumi.decodeObjectList(value, DumpFlag.fromMap),
      ),
    );
  }
}
