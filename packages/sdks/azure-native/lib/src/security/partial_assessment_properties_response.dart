import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes properties of an assessment as related to the standard
class const PartialAssessmentPropertiesResponse({
  /// The assessment key
  final pulumi.Input<String?>? assessmentKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'assessmentKey': ?assessmentKey};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assessmentKey: pulumi.decodeOptionalInput(
        map['assessmentKey'],
        pulumi.decodeString,
      ),
    );
  }
}
