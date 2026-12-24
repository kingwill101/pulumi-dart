import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the tags.
class const MigrateProjectResponseTags({
  final pulumi.Input<String?>? additionalProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'additionalProperties': ?additionalProperties};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalProperties: pulumi.decodeOptionalInput(
        map['additionalProperties'],
        pulumi.decodeString,
      ),
    );
  }
}
