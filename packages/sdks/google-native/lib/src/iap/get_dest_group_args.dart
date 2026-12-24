// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iap_v1_get_dest_group_args_doc}
/// Arguments for getDestGroup.
/// {@endtemplate}
/// {@macro pulumi_iap_v1_get_dest_group_args_doc}
class const GetDestGroupArgs({
  required final pulumi.Input<String> destGroupId,
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destGroupId': destGroupId,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destGroupId: pulumi.decodeInput(map['destGroupId'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
