// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_arn_get_arn_args_doc}
/// Arguments for getArn.
/// {@endtemplate}
/// {@macro pulumi_index_get_arn_get_arn_args_doc}
class const GetArnArgs({
  /// ARN to parse.
  required final pulumi.Input<String> arn,
  final pulumi.Input<String?>? id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'arn': arn, 'id': ?id};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeInput(map['arn'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
    );
  }
}
