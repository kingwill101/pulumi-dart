import 'package:pulumi/pulumi.dart' as pulumi;

class const GetEscalationStep({
  /// Seconds to wait before notifying this step: after the alert fires for the first step, after the previous step for the others.
  required final pulumi.Input<int> delay,

  /// Organization roles whose confirmed members this step notifies.
  required final pulumi.Input<List<String>> roles,

  /// IDs of organization members this step notifies whatever their role.
  required final pulumi.Input<List<String>> userIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'delay': delay,
      'roles': roles,
      'userIds': userIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      delay: pulumi.decodeInput(map['delay'], pulumi.decodeInt),
      roles: pulumi.decodeInput(
        map['roles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      userIds: pulumi.decodeInput(
        map['userIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
