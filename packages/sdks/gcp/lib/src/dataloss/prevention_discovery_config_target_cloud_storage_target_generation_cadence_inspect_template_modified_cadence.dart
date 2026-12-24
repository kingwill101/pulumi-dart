// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PreventionDiscoveryConfigTargetCloudStorageTargetGenerationCadenceInspectTemplateModifiedCadence({
  /// How frequently data profiles can be updated when the template is modified. Defaults to never.
  /// Possible values are: `UPDATE_FREQUENCY_NEVER`, `UPDATE_FREQUENCY_DAILY`, `UPDATE_FREQUENCY_MONTHLY`.
  final pulumi.Input<String?>? frequency,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'frequency': ?frequency};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      frequency: pulumi.decodeOptionalInput(
        map['frequency'],
        pulumi.decodeString,
      ),
    );
  }
}
