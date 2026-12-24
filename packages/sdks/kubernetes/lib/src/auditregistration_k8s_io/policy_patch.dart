// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Policy defines the configuration of how audit events are logged
class const PolicyPatch({
  /// The Level that all requests are recorded at. available options: None, Metadata, Request, RequestResponse required
  final pulumi.Input<String?>? level,

  /// Stages is a list of stages for which events are created.
  final pulumi.Input<List<String>?>? stages,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'level': ?level, 'stages': ?stages};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      level: pulumi.decodeOptionalInput(map['level'], pulumi.decodeString),
      stages: pulumi.decodeOptionalInput(
        map['stages'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
