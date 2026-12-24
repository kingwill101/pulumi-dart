// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ZoneRecord resources.
class const ZoneRecordState({
  /// Comment of the Zone Record.
  final pulumi.Input<String?>? comment,

  /// Name of the Zone Record.
  final pulumi.Input<String?>? name,

  /// Type of the Zone Record.
  final pulumi.Input<String?>? type,

  /// Value of the Zone Record.
  final pulumi.Input<String?>? value,

  /// ID or Name of the parent Zone.
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'comment': ?comment,
      'name': ?name,
      'type': ?type,
      'value': ?value,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      comment: pulumi.decodeOptionalInput(map['comment'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}
