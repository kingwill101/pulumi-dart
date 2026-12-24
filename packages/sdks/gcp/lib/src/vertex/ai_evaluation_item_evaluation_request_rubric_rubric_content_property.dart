import 'package:pulumi/pulumi.dart' as pulumi;

class const AiEvaluationItemEvaluationRequestRubricRubricContentProperty({
  /// Description of the property being evaluated.
  final pulumi.Input<String?>? description,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'description': ?description};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
    );
  }
}
