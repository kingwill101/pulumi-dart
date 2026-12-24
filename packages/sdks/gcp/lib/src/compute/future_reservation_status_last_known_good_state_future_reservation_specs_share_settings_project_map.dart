// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FutureReservationStatusLastKnownGoodStateFutureReservationSpecsShareSettingsProjectMap({
  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  required final pulumi.Input<String> project,

  /// The project ID, should be same as the key of this project config in the parent map.
  final pulumi.Input<String?>? projectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'project': project, 'projectId': ?projectId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
    );
  }
}
