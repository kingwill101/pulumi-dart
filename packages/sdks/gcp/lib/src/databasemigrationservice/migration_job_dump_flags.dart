// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'migration_job_dump_flags_dump_flag.dart';

class const MigrationJobDumpFlags({
  /// A list of dump flags
  /// Structure is documented below.
  final pulumi.Input<List<MigrationJobDumpFlagsDumpFlag>?>? dumpFlags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dumpFlags':
          ?pulumi.Input.mapOptionalInputValue<
            List<MigrationJobDumpFlagsDumpFlag>,
            List<Map<String, dynamic>>
          >(
            dumpFlags,
            (value) =>
                pulumi.Input.encodeList<
                  MigrationJobDumpFlagsDumpFlag,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dumpFlags: pulumi.decodeOptionalInput(
        map['dumpFlags'],
        (value) => pulumi.decodeObjectList(
          value,
          MigrationJobDumpFlagsDumpFlag.fromMap,
        ),
      ),
    );
  }
}
