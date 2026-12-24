// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The Monthly cost of the particular SKU.
class const SkuRecommendationResultsMonthlyCostResponse({
  /// Represents the Cost of Compute.
  final pulumi.Input<double?>? computeCost,

  /// Represents the Cost of Storage.
  final pulumi.Input<double?>? storageCost,

  /// Represents the Total Cost.
  final pulumi.Input<double?>? totalCost,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'computeCost': ?computeCost,
      'storageCost': ?storageCost,
      'totalCost': ?totalCost,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      computeCost: pulumi.decodeOptionalInput(
        map['computeCost'],
        pulumi.decodeNumber,
      ),
      storageCost: pulumi.decodeOptionalInput(
        map['storageCost'],
        pulumi.decodeNumber,
      ),
      totalCost: pulumi.decodeOptionalInput(
        map['totalCost'],
        pulumi.decodeNumber,
      ),
    );
  }
}
