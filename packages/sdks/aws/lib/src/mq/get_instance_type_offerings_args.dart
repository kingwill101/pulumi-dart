// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_mq_get_instance_type_offerings_get_instance_type_offerings_args_doc}
/// Arguments for getInstanceTypeOfferings.
/// {@endtemplate}
/// {@macro pulumi_mq_get_instance_type_offerings_get_instance_type_offerings_args_doc}
class const GetInstanceTypeOfferingsArgs({
  /// Filter response by engine type.
  final pulumi.Input<String?>? engineType,

  /// Filter response by host instance type.
  final pulumi.Input<String?>? hostInstanceType,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Filter response by storage type.
  final pulumi.Input<String?>? storageType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'engineType': ?engineType,
      'hostInstanceType': ?hostInstanceType,
      'region': ?region,
      'storageType': ?storageType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      engineType: pulumi.decodeOptionalInput(
        map['engineType'],
        pulumi.decodeString,
      ),
      hostInstanceType: pulumi.decodeOptionalInput(
        map['hostInstanceType'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      storageType: pulumi.decodeOptionalInput(
        map['storageType'],
        pulumi.decodeString,
      ),
    );
  }
}
