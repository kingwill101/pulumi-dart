import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesDiskDriverStatisticsLatencyHistogramBin({
  required final pulumi.Input<double> start,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'start': start};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(start: pulumi.decodeInput(map['start'], pulumi.decodeNumber));
  }
}
