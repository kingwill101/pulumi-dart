// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_commitment_type.dart';

/// Commitment for a particular resource (a Commitment is composed of one or more of these).
class const ResourceCommitment({
  /// Name of the accelerator type resource. Applicable only when the type is ACCELERATOR.
  final pulumi.Input<String?>? acceleratorType,

  /// The amount of the resource purchased (in a type-dependent unit, such as bytes). For vCPUs, this can just be an integer. For memory, this must be provided in MB. Memory must be a multiple of 256 MB, with up to 6.5GB of memory per every vCPU.
  final pulumi.Input<String?>? amount,

  /// Type of resource for which this commitment applies. Possible values are VCPU, MEMORY, LOCAL_SSD, and ACCELERATOR.
  final pulumi.Input<ResourceCommitmentType?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceleratorType': ?acceleratorType,
      'amount': ?amount,
      'type':
          ?pulumi.Input.mapOptionalInputValue<ResourceCommitmentType, String>(
            type,
            (value) => value.wireValue,
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceleratorType: pulumi.decodeOptionalInput(
        map['acceleratorType'],
        pulumi.decodeString,
      ),
      amount: pulumi.decodeOptionalInput(map['amount'], pulumi.decodeString),
      type: pulumi.decodeEnumOptionalInput(
        map['type'],
        ResourceCommitmentType.fromValue,
      ),
    );
  }
}
