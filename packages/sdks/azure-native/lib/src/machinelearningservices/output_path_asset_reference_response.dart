// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Reference to an asset via its path in a job output.
class const OutputPathAssetReferenceResponse({
  /// ARM resource ID of the job.
  final pulumi.Input<String?>? jobId,

  /// The path of the file/directory in the job output.
  final pulumi.Input<String?>? path,

  /// Enum to determine which reference method to use for an asset.
  /// Expected value is 'OutputPath'.
  required final pulumi.Input<String> referenceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jobId': ?jobId,
      'path': ?path,
      'referenceType': referenceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jobId: pulumi.decodeOptionalInput(map['jobId'], pulumi.decodeString),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      referenceType: pulumi.decodeInput(
        map['referenceType'],
        pulumi.decodeString,
      ),
    );
  }
}
