// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FeatureStatusResponse({
  /// The status representing the state of this feature.
  required final pulumi.Input<String> detailedStatus,

  /// The descriptive message about the current detailed status.
  required final pulumi.Input<String> detailedStatusMessage,

  /// The name of the feature.
  required final pulumi.Input<String> name,

  /// The version of the feature.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'detailedStatus': detailedStatus,
      'detailedStatusMessage': detailedStatusMessage,
      'name': name,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      detailedStatus: pulumi.decodeInput(
        map['detailedStatus'],
        pulumi.decodeString,
      ),
      detailedStatusMessage: pulumi.decodeInput(
        map['detailedStatusMessage'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
