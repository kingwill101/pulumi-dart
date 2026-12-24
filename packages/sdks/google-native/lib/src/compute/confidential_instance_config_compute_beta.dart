// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'confidential_instance_config_confidential_instance_type_compute_beta.dart';

/// A set of Confidential Instance options.
class const ConfidentialInstanceConfigComputeBeta({
  /// Defines the type of technology used by the confidential instance.
  final pulumi.Input<
    ConfidentialInstanceConfigConfidentialInstanceTypeComputeBeta?
  >?
  confidentialInstanceType,

  /// Defines whether the instance should have confidential compute enabled.
  final pulumi.Input<bool?>? enableConfidentialCompute,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'confidentialInstanceType':
          ?pulumi.Input.mapOptionalInputValue<
            ConfidentialInstanceConfigConfidentialInstanceTypeComputeBeta,
            String
          >(confidentialInstanceType, (value) => value.wireValue),
      'enableConfidentialCompute': ?enableConfidentialCompute,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      confidentialInstanceType: pulumi.decodeEnumOptionalInput(
        map['confidentialInstanceType'],
        ConfidentialInstanceConfigConfidentialInstanceTypeComputeBeta.fromValue,
      ),
      enableConfidentialCompute: pulumi.decodeOptionalInput(
        map['enableConfidentialCompute'],
        pulumi.decodeBool,
      ),
    );
  }
}
