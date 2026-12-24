// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Migration Progress
class const MigrationProgressResponse({
  /// Completion Percentage
  final pulumi.Input<double?>? completionPercentage,

  /// Progress Message
  final pulumi.Input<String?>? progressMessage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'completionPercentage': ?completionPercentage,
      'progressMessage': ?progressMessage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      completionPercentage: pulumi.decodeOptionalInput(
        map['completionPercentage'],
        pulumi.decodeNumber,
      ),
      progressMessage: pulumi.decodeOptionalInput(
        map['progressMessage'],
        pulumi.decodeString,
      ),
    );
  }
}
