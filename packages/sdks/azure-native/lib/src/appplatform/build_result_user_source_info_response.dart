// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Reference to a build result
class const BuildResultUserSourceInfoResponse({
  /// Resource id of an existing succeeded build result under the same Spring instance.
  final pulumi.Input<String?>? buildResultId,

  /// Type of the source uploaded
  /// Expected value is 'BuildResult'.
  required final pulumi.Input<String> type,

  /// Version of the source
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buildResultId': ?buildResultId,
      'type': type,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      buildResultId: pulumi.decodeOptionalInput(
        map['buildResultId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
