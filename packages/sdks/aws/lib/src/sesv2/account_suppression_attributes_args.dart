// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sesv2_account_suppression_attributes_account_suppression_attributes_args_doc}
/// The set of arguments for AccountSuppressionAttributes.
/// {@endtemplate}
/// {@macro pulumi_sesv2_account_suppression_attributes_account_suppression_attributes_args_doc}
class const AccountSuppressionAttributesArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Reasons that email addresses are automatically added to the suppression list for your account. Valid values: `COMPLAINT`, `BOUNCE`.
  required final pulumi.Input<List<String>> suppressedReasons,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'suppressedReasons': suppressedReasons,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      suppressedReasons: pulumi.decodeInput(
        map['suppressedReasons'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
