// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProjectCustomOutputConfigurationDocumentFallbackBlueprint({
  /// ARN of the blueprint.
  required final pulumi.Input<String> blueprintArn,

  /// Stage of the blueprint. Valid values: `DEVELOPMENT`, `LIVE`.
  final pulumi.Input<String?>? blueprintStage,

  /// Version of the blueprint.
  final pulumi.Input<String?>? blueprintVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blueprintArn': blueprintArn,
      'blueprintStage': ?blueprintStage,
      'blueprintVersion': ?blueprintVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blueprintArn: pulumi.decodeInput(
        map['blueprintArn'],
        pulumi.decodeString,
      ),
      blueprintStage: pulumi.decodeOptionalInput(
        map['blueprintStage'],
        pulumi.decodeString,
      ),
      blueprintVersion: pulumi.decodeOptionalInput(
        map['blueprintVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
