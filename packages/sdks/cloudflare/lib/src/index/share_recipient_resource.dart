// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ShareRecipientResource({
  /// Error from the most recent attempt to apply the resource to the recipient. Empty string when no error has been recorded.
  final pulumi.Input<String?>? error,

  /// Identifier assigned by the service that owns the shared resource.
  final pulumi.Input<String?>? resourceId,

  /// Resource version applied to the recipient, if reconciliation has occurred.
  final pulumi.Input<int?>? resourceVersion,

  /// Whether the error is terminal or will be continually retried.
  final pulumi.Input<bool?>? terminal,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'error': ?error,
      'resourceId': ?resourceId,
      'resourceVersion': ?resourceVersion,
      'terminal': ?terminal,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      error: pulumi.decodeOptionalInput(map['error'], pulumi.decodeString),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
      resourceVersion: pulumi.decodeOptionalInput(
        map['resourceVersion'],
        pulumi.decodeInt,
      ),
      terminal: pulumi.decodeOptionalInput(map['terminal'], pulumi.decodeBool),
    );
  }
}
