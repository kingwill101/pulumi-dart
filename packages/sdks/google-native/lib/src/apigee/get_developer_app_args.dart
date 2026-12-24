// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigee_v1_get_developer_app_args_doc}
/// Arguments for getDeveloperApp.
/// {@endtemplate}
/// {@macro pulumi_apigee_v1_get_developer_app_args_doc}
class const GetDeveloperAppArgs({
  required final pulumi.Input<String> appId,
  required final pulumi.Input<String> developerId,
  final pulumi.Input<String?>? entity,
  required final pulumi.Input<String> organizationId,
  final pulumi.Input<String?>? query,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appId': appId,
      'developerId': developerId,
      'entity': ?entity,
      'organizationId': organizationId,
      'query': ?query,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appId: pulumi.decodeInput(map['appId'], pulumi.decodeString),
      developerId: pulumi.decodeInput(map['developerId'], pulumi.decodeString),
      entity: pulumi.decodeOptionalInput(map['entity'], pulumi.decodeString),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      query: pulumi.decodeOptionalInput(map['query'], pulumi.decodeString),
    );
  }
}
