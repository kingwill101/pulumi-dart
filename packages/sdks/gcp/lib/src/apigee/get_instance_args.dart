// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigee_get_instance_get_instance_args_doc}
/// Arguments for getInstance.
/// {@endtemplate}
/// {@macro pulumi_apigee_get_instance_get_instance_args_doc}
class const GetInstanceArgs({
  /// The name of the Apigee instance. [3]
  required final pulumi.Input<String> name,

  /// The Apigee Organization associated with the instance, in the format `organizations/{{org_name}}`. [3]
  required final pulumi.Input<String> orgId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'orgId': orgId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      orgId: pulumi.decodeInput(map['orgId'], pulumi.decodeString),
    );
  }
}
