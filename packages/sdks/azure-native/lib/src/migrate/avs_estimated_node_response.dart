// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Details on the Estimated nodes for AVS Assessment.
class const AvsEstimatedNodeResponse({
  /// Predicted CPU utilization.
  final pulumi.Input<double?>? cpuUtilization,

  /// FttRaidLevel recommended for Node.
  final pulumi.Input<String?>? fttRaidLevel,

  /// Total monthly cost for type and number of nodes.
  final pulumi.Input<double?>? monthlyPrice,

  /// Number of nodes that will be needed.
  final pulumi.Input<int?>? nodeNumber,

  /// Recommended SKU.
  final pulumi.Input<String?>? nodeType,

  /// Pricing model indicates what hour multiplier to use while estimating the Nodes cost.
  final pulumi.Input<String?>? pricingModel,

  /// Predicted RAM utilization.
  final pulumi.Input<double?>? ramUtilization,

  /// Predicted storage utilization.
  final pulumi.Input<double?>? storageUtilization,

  /// Predicted total CPU cores across the set of nodes.
  final pulumi.Input<double?>? totalCpu,

  /// Predicted total RAM used in GB.
  final pulumi.Input<double?>? totalRam,

  /// Predicted total Storage used in GB.
  final pulumi.Input<double?>? totalStorage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cpuUtilization': ?cpuUtilization,
      'fttRaidLevel': ?fttRaidLevel,
      'monthlyPrice': ?monthlyPrice,
      'nodeNumber': ?nodeNumber,
      'nodeType': ?nodeType,
      'pricingModel': ?pricingModel,
      'ramUtilization': ?ramUtilization,
      'storageUtilization': ?storageUtilization,
      'totalCpu': ?totalCpu,
      'totalRam': ?totalRam,
      'totalStorage': ?totalStorage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpuUtilization: pulumi.decodeOptionalInput(
        map['cpuUtilization'],
        pulumi.decodeNumber,
      ),
      fttRaidLevel: pulumi.decodeOptionalInput(
        map['fttRaidLevel'],
        pulumi.decodeString,
      ),
      monthlyPrice: pulumi.decodeOptionalInput(
        map['monthlyPrice'],
        pulumi.decodeNumber,
      ),
      nodeNumber: pulumi.decodeOptionalInput(
        map['nodeNumber'],
        pulumi.decodeInt,
      ),
      nodeType: pulumi.decodeOptionalInput(
        map['nodeType'],
        pulumi.decodeString,
      ),
      pricingModel: pulumi.decodeOptionalInput(
        map['pricingModel'],
        pulumi.decodeString,
      ),
      ramUtilization: pulumi.decodeOptionalInput(
        map['ramUtilization'],
        pulumi.decodeNumber,
      ),
      storageUtilization: pulumi.decodeOptionalInput(
        map['storageUtilization'],
        pulumi.decodeNumber,
      ),
      totalCpu: pulumi.decodeOptionalInput(
        map['totalCpu'],
        pulumi.decodeNumber,
      ),
      totalRam: pulumi.decodeOptionalInput(
        map['totalRam'],
        pulumi.decodeNumber,
      ),
      totalStorage: pulumi.decodeOptionalInput(
        map['totalStorage'],
        pulumi.decodeNumber,
      ),
    );
  }
}
