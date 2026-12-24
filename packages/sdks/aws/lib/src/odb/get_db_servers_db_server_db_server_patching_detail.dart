// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDbServersDbServerDbServerPatchingDetail({
  /// Estimated time, in minutes, that it takes to patch the database server.
  required final pulumi.Input<int> estimatedPatchDuration,

  /// Status of the patching operation.
  required final pulumi.Input<String> patchingStatus,

  /// Date and time when the patching operation ended.
  required final pulumi.Input<String> timePatchingEnded,

  /// Date and time when the patching operation started.
  required final pulumi.Input<String> timePatchingStarted,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'estimatedPatchDuration': estimatedPatchDuration,
      'patchingStatus': patchingStatus,
      'timePatchingEnded': timePatchingEnded,
      'timePatchingStarted': timePatchingStarted,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      estimatedPatchDuration: pulumi.decodeInput(
        map['estimatedPatchDuration'],
        pulumi.decodeInt,
      ),
      patchingStatus: pulumi.decodeInput(
        map['patchingStatus'],
        pulumi.decodeString,
      ),
      timePatchingEnded: pulumi.decodeInput(
        map['timePatchingEnded'],
        pulumi.decodeString,
      ),
      timePatchingStarted: pulumi.decodeInput(
        map['timePatchingStarted'],
        pulumi.decodeString,
      ),
    );
  }
}
