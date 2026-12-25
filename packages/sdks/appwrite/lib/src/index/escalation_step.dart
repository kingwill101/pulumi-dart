import 'package:pulumi/pulumi.dart' as pulumi;

class const EscalationStep({
  /// Seconds to wait before notifying this step, from 0 to 2592000: after the alert fires for the first step, after the previous step for the others. Defaults to 0.
  final pulumi.Input<int?>? delay,

  /// Organization roles, such as owner or developer, whose confirmed members this step notifies. Defaults to none.
  final pulumi.Input<List<String>?>? roles,

  /// IDs of organization members who accepted their invitation, notified by this step whatever their role. Defaults to none.
  final pulumi.Input<List<String>?>? userIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'delay': ?delay,
      'roles': ?roles,
      'userIds': ?userIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      delay: pulumi.decodeOptionalInput(map['delay'], pulumi.decodeInt),
      roles: pulumi.decodeOptionalInput(
        map['roles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      userIds: pulumi.decodeOptionalInput(
        map['userIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
