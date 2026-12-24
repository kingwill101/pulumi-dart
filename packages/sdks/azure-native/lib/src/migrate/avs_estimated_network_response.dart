// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Details on the Estimated Network Costs for AVS Assessment.
class const AvsEstimatedNetworkResponse({
  /// Monthly cost for network type.
  final pulumi.Input<double?>? monthlyPrice,

  /// Recommended Network Sku.
  final pulumi.Input<String?>? networkType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'monthlyPrice': ?monthlyPrice,
      'networkType': ?networkType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      monthlyPrice: pulumi.decodeOptionalInput(
        map['monthlyPrice'],
        pulumi.decodeNumber,
      ),
      networkType: pulumi.decodeOptionalInput(
        map['networkType'],
        pulumi.decodeString,
      ),
    );
  }
}
