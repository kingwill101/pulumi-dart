// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_arn_parse_arn_parse_args_doc}
/// Arguments for arnParse.
/// {@endtemplate}
/// {@macro pulumi_index_arn_parse_arn_parse_args_doc}
class const ArnParseArgs({
  /// ARN (Amazon Resource Name) to parse
  required final pulumi.Input<String> arn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'arn': arn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(arn: pulumi.decodeInput(map['arn'], pulumi.decodeString));
  }
}
