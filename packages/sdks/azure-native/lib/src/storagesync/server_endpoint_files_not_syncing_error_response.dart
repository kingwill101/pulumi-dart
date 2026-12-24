// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Files not syncing error object
class const ServerEndpointFilesNotSyncingErrorResponse({
  /// Error code (HResult)
  required final pulumi.Input<int> errorCode,

  /// Count of persistent files not syncing with the specified error code
  required final pulumi.Input<double> persistentCount,

  /// Count of transient files not syncing with the specified error code
  required final pulumi.Input<double> transientCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorCode': errorCode,
      'persistentCount': persistentCount,
      'transientCount': transientCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorCode: pulumi.decodeInput(map['errorCode'], pulumi.decodeInt),
      persistentCount: pulumi.decodeInput(
        map['persistentCount'],
        pulumi.decodeNumber,
      ),
      transientCount: pulumi.decodeInput(
        map['transientCount'],
        pulumi.decodeNumber,
      ),
    );
  }
}
