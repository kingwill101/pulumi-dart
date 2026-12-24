// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_txt_record_txt_record_args_doc}
/// Arguments for txtRecord.
/// {@endtemplate}
/// {@macro pulumi_index_txt_record_txt_record_args_doc}
class const TxtRecordArgs({
  /// Record value to format.
  required final pulumi.Input<String> record,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'record': record};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(record: pulumi.decodeInput(map['record'], pulumi.decodeString));
  }
}
