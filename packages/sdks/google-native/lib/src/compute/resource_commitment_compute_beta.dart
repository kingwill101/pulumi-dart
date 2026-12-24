// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_commitment_type_compute_beta.dart';

/// Commitment for a particular resource (a Commitment is composed of one or more of these).
class const ResourceCommitmentComputeBeta({
  /// Name of the accelerator type resource. Applicable only when the type is ACCELERATOR.
  final pulumi.Input<String?>? acceleratorType,

  /// The amount of the resource purchased (in a type-dependent unit, such as bytes). For vCPUs, this can just be an integer. For memory, this must be provided in MB. Memory must be a multiple of 256 MB, with up to 6.5GB of memory per every vCPU.
  final pulumi.Input<String?>? amount,

  /// Type of resource for which this commitment applies. Possible values are VCPU, MEMORY, LOCAL_SSD, and ACCELERATOR.
  final pulumi.Input<ResourceCommitmentTypeComputeBeta?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceleratorType': ?acceleratorType,
      'amount': ?amount,
      'type':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceCommitmentTypeComputeBeta,
            String
          >(type, (value) => value.wireValue),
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
        ResourceCommitmentTypeComputeBeta.fromValue,
      ),
    );
  }
}
