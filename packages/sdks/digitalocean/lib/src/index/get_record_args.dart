// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_record_get_record_args_doc}
/// Arguments for getRecord.
/// {@endtemplate}
/// {@macro pulumi_index_get_record_get_record_args_doc}
class const GetRecordArgs({
  /// The domain name of the record.
  required final pulumi.Input<String> domain,

  /// The name of the record.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'domain': domain, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domain: pulumi.decodeInput(map['domain'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
