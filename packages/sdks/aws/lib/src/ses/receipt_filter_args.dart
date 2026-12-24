// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ses_receipt_filter_receipt_filter_args_doc}
/// The set of arguments for ReceiptFilter.
/// {@endtemplate}
/// {@macro pulumi_ses_receipt_filter_receipt_filter_args_doc}
class const ReceiptFilterArgs({
  /// IP address or address range to filter, in CIDR notation
  required final pulumi.Input<String> cidr,

  /// Name of the filter
  final pulumi.Input<String?>? name,

  /// Block or Allow
  required final pulumi.Input<String> policy,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cidr': cidr,
      'name': ?name,
      'policy': policy,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cidr: pulumi.decodeInput(map['cidr'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      policy: pulumi.decodeInput(map['policy'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
