import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_escalation_get_escalation_args_doc}
/// Arguments for getEscalation.
/// {@endtemplate}
/// {@macro pulumi_index_get_escalation_get_escalation_args_doc}
class const GetEscalationArgs({
  required final pulumi.Input<String> id,
  final pulumi.Input<String?>? organizationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id, 'organizationId': ?organizationId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      organizationId: pulumi.decodeOptionalInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
    );
  }
}
