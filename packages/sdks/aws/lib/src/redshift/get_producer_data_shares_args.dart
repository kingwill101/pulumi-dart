// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_redshift_get_producer_data_shares_get_producer_data_shares_args_doc}
/// Arguments for getProducerDataShares.
/// {@endtemplate}
/// {@macro pulumi_redshift_get_producer_data_shares_get_producer_data_shares_args_doc}
class const GetProducerDataSharesArgs({
  /// ARN of the producer namespace that returns in the list of datashares.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> producerArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Status of a datashare in the producer. Valid values are `ACTIVE`, `AUTHORIZED`, `PENDING_AUTHORIZATION`, `DEAUTHORIZED`, and `REJECTED`. Omit this argument to return all statuses.
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'producerArn': producerArn,
      'region': ?region,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      producerArn: pulumi.decodeInput(map['producerArn'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
