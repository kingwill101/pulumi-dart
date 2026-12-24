// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const JobTemplateJobTemplateDataConfigurationOverridesApplicationConfigurationConfiguration({
  /// The classification within a configuration.
  final pulumi.Input<String?>? classification,

  /// A set of properties specified within a configuration classification.
  final pulumi.Input<Map<String, String>?>? properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'classification': ?classification,
      'properties': ?properties,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      classification: pulumi.decodeOptionalInput(
        map['classification'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
