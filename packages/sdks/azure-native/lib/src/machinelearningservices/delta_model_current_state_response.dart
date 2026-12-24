// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Contract for DeltaModelCurrentState.
class DeltaModelCurrentStateResponse {
  /// Gets or sets Count of instances with model.
  final pulumi.Input<int?>? count;

  /// Gets or sets sample of instances with model.
  final pulumi.Input<String?>? sampleInstanceID;

  /// Gets or sets status.
  final pulumi.Input<String?>? status;

  /// Creates a new [DeltaModelCurrentStateResponse].
  /// [count] Gets or sets Count of instances with model.
  /// [sampleInstanceID] Gets or sets sample of instances with model.
  /// [status] Gets or sets status.
  new({pulumi.Input<int?>? count, this.sampleInstanceID, this.status})
    : count = count ?? pulumi.Input.fromValue(0);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'count': ?count,
      'sampleInstanceID': ?sampleInstanceID,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeOptionalInput(map['count'], pulumi.decodeInt),
      sampleInstanceID: pulumi.decodeOptionalInput(
        map['sampleInstanceID'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
