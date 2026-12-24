// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_zone_record_zone_record_args_doc}
/// The set of arguments for ZoneRecord.
/// {@endtemplate}
/// {@macro pulumi_index_zone_record_zone_record_args_doc}
class const ZoneRecordArgs({
  /// Comment of the Zone Record.
  final pulumi.Input<String?>? comment,

  /// Name of the Zone Record.
  final pulumi.Input<String?>? name,

  /// Type of the Zone Record.
  required final pulumi.Input<String> type,

  /// Value of the Zone Record.
  required final pulumi.Input<String> value,

  /// ID or Name of the parent Zone.
  required final pulumi.Input<String> zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'comment': ?comment,
      'name': ?name,
      'type': type,
      'value': value,
      'zone': zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      comment: pulumi.decodeOptionalInput(map['comment'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
      zone: pulumi.decodeInput(map['zone'], pulumi.decodeString),
    );
  }
}
