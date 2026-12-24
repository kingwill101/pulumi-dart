// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudfront_get_function_get_function_args_doc}
/// Arguments for getFunction.
/// {@endtemplate}
/// {@macro pulumi_cloudfront_get_function_get_function_args_doc}
class const GetFunctionArgs({
  /// Name of the CloudFront function.
  required final pulumi.Input<String> name,

  /// Function’s stage, either `DEVELOPMENT` or `LIVE`.
  required final pulumi.Input<String> stage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'stage': stage};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      stage: pulumi.decodeInput(map['stage'], pulumi.decodeString),
    );
  }
}
