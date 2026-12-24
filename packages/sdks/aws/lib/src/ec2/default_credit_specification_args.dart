// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'default_credit_specification_timeouts.dart';

/// {@template pulumi_ec2_default_credit_specification_default_credit_specification_args_doc}
/// The set of arguments for DefaultCreditSpecification.
/// {@endtemplate}
/// {@macro pulumi_ec2_default_credit_specification_default_credit_specification_args_doc}
class const DefaultCreditSpecificationArgs({
  /// Credit option for CPU usage of the instance family. Valid values: `standard`, `unlimited`.
  required final pulumi.Input<String> cpuCredits,

  /// Instance family. Valid values are `t2`, `t3`, `t3a`, `t4g`, `t8i`, `t9g`.
  required final pulumi.Input<String> instanceFamily,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
  final pulumi.Input<DefaultCreditSpecificationTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cpuCredits': cpuCredits,
      'instanceFamily': instanceFamily,
      'region': ?region,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            DefaultCreditSpecificationTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpuCredits: pulumi.decodeInput(map['cpuCredits'], pulumi.decodeString),
      instanceFamily: pulumi.decodeInput(
        map['instanceFamily'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        DefaultCreditSpecificationTimeouts.fromMap,
      ),
    );
  }
}
