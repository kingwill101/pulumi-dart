// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KxClusterTickerplantLogConfiguration({
  /// Names of the volumes for tickerplant logs.
  required final pulumi.Input<List<String>> tickerplantLogVolumes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'tickerplantLogVolumes': tickerplantLogVolumes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tickerplantLogVolumes: pulumi.decodeInput(
        map['tickerplantLogVolumes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
