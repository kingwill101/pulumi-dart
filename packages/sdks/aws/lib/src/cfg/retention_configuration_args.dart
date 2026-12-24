// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cfg_retention_configuration_retention_configuration_args_doc}
/// The set of arguments for RetentionConfiguration.
/// {@endtemplate}
/// {@macro pulumi_cfg_retention_configuration_retention_configuration_args_doc}
class const RetentionConfigurationArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The number of days AWS Config stores historical information.
  required final pulumi.Input<int> retentionPeriodInDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'retentionPeriodInDays': retentionPeriodInDays,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      retentionPeriodInDays: pulumi.decodeInput(
        map['retentionPeriodInDays'],
        pulumi.decodeInt,
      ),
    );
  }
}
