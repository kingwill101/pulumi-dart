// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The sync properties of the connected registry with its parent.
class const SyncProperties({
  /// The period of time for which a message is available to sync before it is expired. Specify the duration using the format P[n]Y[n]M[n]DT[n]H[n]M[n]S as per ISO8601.
  required final pulumi.Input<String> messageTtl,

  /// The cron expression indicating the schedule that the connected registry will sync with its parent.
  final pulumi.Input<String?>? schedule,

  /// The time window during which sync is enabled for each schedule occurrence. Specify the duration using the format P[n]Y[n]M[n]DT[n]H[n]M[n]S as per ISO8601.
  final pulumi.Input<String?>? syncWindow,

  /// The resource ID of the ACR token used to authenticate the connected registry to its parent during sync.
  required final pulumi.Input<String> tokenId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'messageTtl': messageTtl,
      'schedule': ?schedule,
      'syncWindow': ?syncWindow,
      'tokenId': tokenId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      messageTtl: pulumi.decodeInput(map['messageTtl'], pulumi.decodeString),
      schedule: pulumi.decodeOptionalInput(
        map['schedule'],
        pulumi.decodeString,
      ),
      syncWindow: pulumi.decodeOptionalInput(
        map['syncWindow'],
        pulumi.decodeString,
      ),
      tokenId: pulumi.decodeInput(map['tokenId'], pulumi.decodeString),
    );
  }
}
