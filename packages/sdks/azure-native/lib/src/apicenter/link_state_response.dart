// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The link state.
class const LinkStateResponse({
  /// The timestamp of the last update of the link state.
  required final pulumi.Input<String> lastUpdatedOn,

  /// The state message.
  final pulumi.Input<String?>? message,

  /// The state of the link.
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastUpdatedOn': lastUpdatedOn,
      'message': ?message,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastUpdatedOn: pulumi.decodeInput(
        map['lastUpdatedOn'],
        pulumi.decodeString,
      ),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
