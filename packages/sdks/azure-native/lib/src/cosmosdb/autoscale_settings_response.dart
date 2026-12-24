// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AutoscaleSettingsResponse({
  /// Represents maximum throughput, the resource can scale up to.
  final pulumi.Input<int?>? maxThroughput,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'maxThroughput': ?maxThroughput};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxThroughput: pulumi.decodeOptionalInput(
        map['maxThroughput'],
        pulumi.decodeInt,
      ),
    );
  }
}
