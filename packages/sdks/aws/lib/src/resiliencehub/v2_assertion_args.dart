// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_resiliencehub_v2_assertion_v2_assertion_args_doc}
/// The set of arguments for V2Assertion.
/// {@endtemplate}
/// {@macro pulumi_resiliencehub_v2_assertion_v2_assertion_args_doc}
class const V2AssertionArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the service this assertion belongs to. Changing this value requires creating a new resource.
  required final pulumi.Input<String> serviceArn,

  /// Text of the resilience assertion.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> text,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'serviceArn': serviceArn,
      'text': text,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      serviceArn: pulumi.decodeInput(map['serviceArn'], pulumi.decodeString),
      text: pulumi.decodeInput(map['text'], pulumi.decodeString),
    );
  }
}
