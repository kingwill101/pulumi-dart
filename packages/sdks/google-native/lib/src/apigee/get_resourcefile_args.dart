// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigee_v1_get_resourcefile_args_doc}
/// Arguments for getResourcefile.
/// {@endtemplate}
/// {@macro pulumi_apigee_v1_get_resourcefile_args_doc}
class const GetResourcefileArgs({
  required final pulumi.Input<String> environmentId,
  required final pulumi.Input<String> name,
  required final pulumi.Input<String> organizationId,
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environmentId': environmentId,
      'name': name,
      'organizationId': organizationId,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      environmentId: pulumi.decodeInput(
        map['environmentId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
