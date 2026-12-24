// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dump_flag_response.dart';

/// Dump flags definition.
class const DumpFlagsResponse({
  /// The flags for the initial dump.
  required final pulumi.Input<List<DumpFlagResponse>> dumpFlags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dumpFlags':
          pulumi.Input.mapInputValue<
            List<DumpFlagResponse>,
            List<Map<String, dynamic>>
          >(
            dumpFlags,
            (value) =>
                pulumi.Input.encodeList<DumpFlagResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dumpFlags: pulumi.decodeInput(
        map['dumpFlags'],
        (value) => pulumi.decodeObjectList(value, DumpFlagResponse.fromMap),
      ),
    );
  }
}
