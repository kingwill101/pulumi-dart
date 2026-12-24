// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Parameters to indicate the information about the restore.
class const ResourceRestoreParametersResponse({
  /// The id of the restorable database account from which the restore has to be initiated. For example: /subscriptions/{subscriptionId}/providers/Microsoft.DocumentDB/locations/{location}/restorableDatabaseAccounts/{restorableDatabaseAccountName}
  final pulumi.Input<String?>? restoreSource,

  /// Time to which the account has to be restored (ISO-8601 format).
  final pulumi.Input<String?>? restoreTimestampInUtc,

  /// Specifies whether the restored account will have Time-To-Live disabled upon the successful restore.
  final pulumi.Input<bool?>? restoreWithTtlDisabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'restoreSource': ?restoreSource,
      'restoreTimestampInUtc': ?restoreTimestampInUtc,
      'restoreWithTtlDisabled': ?restoreWithTtlDisabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      restoreSource: pulumi.decodeOptionalInput(
        map['restoreSource'],
        pulumi.decodeString,
      ),
      restoreTimestampInUtc: pulumi.decodeOptionalInput(
        map['restoreTimestampInUtc'],
        pulumi.decodeString,
      ),
      restoreWithTtlDisabled: pulumi.decodeOptionalInput(
        map['restoreWithTtlDisabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
