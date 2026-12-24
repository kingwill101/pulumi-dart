// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for a scoring code asset.
class const CodeConfigurationResponse({
  /// ARM resource ID of the code asset.
  final pulumi.Input<String?>? codeId,

  /// [Required] The script to execute on startup. eg. "score.py"
  required final pulumi.Input<String> scoringScript,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'codeId': ?codeId, 'scoringScript': scoringScript};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      codeId: pulumi.decodeOptionalInput(map['codeId'], pulumi.decodeString),
      scoringScript: pulumi.decodeInput(
        map['scoringScript'],
        pulumi.decodeString,
      ),
    );
  }
}
