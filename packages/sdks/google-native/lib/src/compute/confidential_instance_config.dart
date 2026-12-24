// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'confidential_instance_config_confidential_instance_type.dart';

/// A set of Confidential Instance options.
class const ConfidentialInstanceConfig({
  /// Defines the type of technology used by the confidential instance.
  final pulumi.Input<ConfidentialInstanceConfigConfidentialInstanceType?>?
  confidentialInstanceType,

  /// Defines whether the instance should have confidential compute enabled.
  final pulumi.Input<bool?>? enableConfidentialCompute,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'confidentialInstanceType':
          ?pulumi.Input.mapOptionalInputValue<
            ConfidentialInstanceConfigConfidentialInstanceType,
            String
          >(confidentialInstanceType, (value) => value.wireValue),
      'enableConfidentialCompute': ?enableConfidentialCompute,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      confidentialInstanceType: pulumi.decodeEnumOptionalInput(
        map['confidentialInstanceType'],
        ConfidentialInstanceConfigConfidentialInstanceType.fromValue,
      ),
      enableConfidentialCompute: pulumi.decodeOptionalInput(
        map['enableConfidentialCompute'],
        pulumi.decodeBool,
      ),
    );
  }
}
