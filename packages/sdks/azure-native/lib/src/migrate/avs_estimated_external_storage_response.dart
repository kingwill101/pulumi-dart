// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Details on the Estimated External Storage for AVS Assessment.
class const AvsEstimatedExternalStorageResponse({
  /// Total monthly cost for type of storage.
  final pulumi.Input<double?>? monthlyPrice,

  /// Recommended External Storage.
  final pulumi.Input<String?>? storageType,

  /// Predicted storage utilization.
  final pulumi.Input<double?>? storageUtilization,

  /// Predicted total Storage used in GB.
  final pulumi.Input<double?>? totalStorageInGB,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'monthlyPrice': ?monthlyPrice,
      'storageType': ?storageType,
      'storageUtilization': ?storageUtilization,
      'totalStorageInGB': ?totalStorageInGB,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      monthlyPrice: pulumi.decodeOptionalInput(
        map['monthlyPrice'],
        pulumi.decodeNumber,
      ),
      storageType: pulumi.decodeOptionalInput(
        map['storageType'],
        pulumi.decodeString,
      ),
      storageUtilization: pulumi.decodeOptionalInput(
        map['storageUtilization'],
        pulumi.decodeNumber,
      ),
      totalStorageInGB: pulumi.decodeOptionalInput(
        map['totalStorageInGB'],
        pulumi.decodeNumber,
      ),
    );
  }
}
