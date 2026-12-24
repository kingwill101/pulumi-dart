// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dns_v1beta2_get_change_dns_v1beta2_args_doc}
/// Arguments for getChange.
/// {@endtemplate}
/// {@macro pulumi_dns_v1beta2_get_change_dns_v1beta2_args_doc}
class const GetChangeDnsV1beta2Args({
  required final pulumi.Input<String> changeId,
  final pulumi.Input<String?>? clientOperationId,
  required final pulumi.Input<String> managedZone,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'changeId': changeId,
      'clientOperationId': ?clientOperationId,
      'managedZone': managedZone,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      changeId: pulumi.decodeInput(map['changeId'], pulumi.decodeString),
      clientOperationId: pulumi.decodeOptionalInput(
        map['clientOperationId'],
        pulumi.decodeString,
      ),
      managedZone: pulumi.decodeInput(map['managedZone'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
