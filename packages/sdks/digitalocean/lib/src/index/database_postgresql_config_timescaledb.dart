// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DatabasePostgresqlConfigTimescaledb({
  final pulumi.Input<int?>? maxBackgroundWorkers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'maxBackgroundWorkers': ?maxBackgroundWorkers};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxBackgroundWorkers: pulumi.decodeOptionalInput(
        map['maxBackgroundWorkers'],
        pulumi.decodeInt,
      ),
    );
  }
}
