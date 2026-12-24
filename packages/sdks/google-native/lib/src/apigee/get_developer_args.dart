// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigee_v1_get_developer_args_doc}
/// Arguments for getDeveloper.
/// {@endtemplate}
/// {@macro pulumi_apigee_v1_get_developer_args_doc}
class const GetDeveloperArgs({
  final pulumi.Input<String?>? action,
  required final pulumi.Input<String> developerId,
  required final pulumi.Input<String> organizationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'developerId': developerId,
      'organizationId': organizationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], pulumi.decodeString),
      developerId: pulumi.decodeInput(map['developerId'], pulumi.decodeString),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
    );
  }
}
