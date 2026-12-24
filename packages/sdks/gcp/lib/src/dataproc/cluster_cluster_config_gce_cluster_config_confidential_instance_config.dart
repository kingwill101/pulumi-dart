// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterClusterConfigGceClusterConfigConfidentialInstanceConfig({
  /// Defines the confidential compute type of the instance. Valid values are `"CONFIDENTIAL_INSTANCE_TYPE_UNSPECIFIED"`, `"SEV"`, `"SEV_SNP"`, `"TDX"`.
  final pulumi.Input<String?>? confidentialInstanceType,

  /// Defines whether the instance should have confidential compute enabled. `enableConfidentialCompute` is deprecated and will be removed in a future major release. Use `confidentialInstanceType` instead.
  final pulumi.Input<bool?>? enableConfidentialCompute,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'confidentialInstanceType': ?confidentialInstanceType,
      'enableConfidentialCompute': ?enableConfidentialCompute,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      confidentialInstanceType: pulumi.decodeOptionalInput(
        map['confidentialInstanceType'],
        pulumi.decodeString,
      ),
      enableConfidentialCompute: pulumi.decodeOptionalInput(
        map['enableConfidentialCompute'],
        pulumi.decodeBool,
      ),
    );
  }
}
