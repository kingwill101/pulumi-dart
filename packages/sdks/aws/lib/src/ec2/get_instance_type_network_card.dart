// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetInstanceTypeNetworkCard({
  required final pulumi.Input<double> baselineBandwidth,
  required final pulumi.Input<int> index,
  required final pulumi.Input<int> maximumInterfaces,
  required final pulumi.Input<double> peakBandwidth,
  required final pulumi.Input<String> performance,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baselineBandwidth': baselineBandwidth,
      'index': index,
      'maximumInterfaces': maximumInterfaces,
      'peakBandwidth': peakBandwidth,
      'performance': performance,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baselineBandwidth: pulumi.decodeInput(
        map['baselineBandwidth'],
        pulumi.decodeNumber,
      ),
      index: pulumi.decodeInput(map['index'], pulumi.decodeInt),
      maximumInterfaces: pulumi.decodeInput(
        map['maximumInterfaces'],
        pulumi.decodeInt,
      ),
      peakBandwidth: pulumi.decodeInput(
        map['peakBandwidth'],
        pulumi.decodeNumber,
      ),
      performance: pulumi.decodeInput(map['performance'], pulumi.decodeString),
    );
  }
}
