import 'package:pulumi/pulumi.dart' as pulumi;

class const AiTrainingPipelineInputDataConfigGcsDestination({
  /// The Cloud Storage URI prefix to write to.
  required final pulumi.Input<String> outputUriPrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'outputUriPrefix': outputUriPrefix};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      outputUriPrefix: pulumi.decodeInput(
        map['outputUriPrefix'],
        pulumi.decodeString,
      ),
    );
  }
}
