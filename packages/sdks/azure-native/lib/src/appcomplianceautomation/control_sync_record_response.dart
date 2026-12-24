// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A class represent the control record synchronized from app compliance.
class const ControlSyncRecordResponse({
  /// The Id of the control. e.g. "Operational_Security_10"
  final pulumi.Input<String?>? controlId,

  /// Control status synchronized from app compliance.
  final pulumi.Input<String?>? controlStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'controlId': ?controlId,
      'controlStatus': ?controlStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      controlId: pulumi.decodeOptionalInput(
        map['controlId'],
        pulumi.decodeString,
      ),
      controlStatus: pulumi.decodeOptionalInput(
        map['controlStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
