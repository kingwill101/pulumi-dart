// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering WorkingStorage resources.
class const WorkingStorageState({
  /// Local disk identifier. For example, `pci-0000:03:00.0-scsi-0:0:0:0`.
  final pulumi.Input<String?>? diskId,

  /// ARN of the gateway.
  final pulumi.Input<String?>? gatewayArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskId': ?diskId,
      'gatewayArn': ?gatewayArn,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskId: pulumi.decodeOptionalInput(map['diskId'], pulumi.decodeString),
      gatewayArn: pulumi.decodeOptionalInput(
        map['gatewayArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
