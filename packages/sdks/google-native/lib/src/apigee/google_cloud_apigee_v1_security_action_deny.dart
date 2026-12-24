// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Message that should be set in case of a Deny Action.
class const GoogleCloudApigeeV1SecurityActionDeny({
  /// Optional. The HTTP response code if the Action = DENY.
  final pulumi.Input<int?>? responseCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'responseCode': ?responseCode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      responseCode: pulumi.decodeOptionalInput(
        map['responseCode'],
        pulumi.decodeInt,
      ),
    );
  }
}
