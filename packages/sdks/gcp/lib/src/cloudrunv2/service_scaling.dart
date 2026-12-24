// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceScaling({
  /// Total instance count for the service in manual scaling mode. This number of instances is divided among all revisions with specified traffic based on the percent of traffic they are receiving.
  final pulumi.Input<int?>? manualInstanceCount,

  /// Combined maximum number of instances for all revisions receiving traffic.
  final pulumi.Input<int?>? maxInstanceCount,

  /// Minimum number of instances for the service, to be divided among all revisions receiving traffic.
  final pulumi.Input<int?>? minInstanceCount,

  /// The [scaling mode](https://cloud.google.com/run/docs/reference/rest/v2/projects.locations.services#scalingmode) for the service.
  /// Possible values are: `AUTOMATIC`, `MANUAL`.
  final pulumi.Input<String?>? scalingMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'manualInstanceCount': ?manualInstanceCount,
      'maxInstanceCount': ?maxInstanceCount,
      'minInstanceCount': ?minInstanceCount,
      'scalingMode': ?scalingMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      manualInstanceCount: pulumi.decodeOptionalInput(
        map['manualInstanceCount'],
        pulumi.decodeInt,
      ),
      maxInstanceCount: pulumi.decodeOptionalInput(
        map['maxInstanceCount'],
        pulumi.decodeInt,
      ),
      minInstanceCount: pulumi.decodeOptionalInput(
        map['minInstanceCount'],
        pulumi.decodeInt,
      ),
      scalingMode: pulumi.decodeOptionalInput(
        map['scalingMode'],
        pulumi.decodeString,
      ),
    );
  }
}
