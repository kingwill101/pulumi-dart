// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Info about origin if it is linked.
class const LinkedInfoResponse({
  /// LinkedId id.
  final pulumi.Input<String?>? linkedId,

  /// Linked resource name.
  final pulumi.Input<String?>? linkedResourceName,

  /// Datastore origin
  final pulumi.Input<String?>? origin,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'linkedId': ?linkedId,
      'linkedResourceName': ?linkedResourceName,
      'origin': ?origin,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      linkedId: pulumi.decodeOptionalInput(
        map['linkedId'],
        pulumi.decodeString,
      ),
      linkedResourceName: pulumi.decodeOptionalInput(
        map['linkedResourceName'],
        pulumi.decodeString,
      ),
      origin: pulumi.decodeOptionalInput(map['origin'], pulumi.decodeString),
    );
  }
}
