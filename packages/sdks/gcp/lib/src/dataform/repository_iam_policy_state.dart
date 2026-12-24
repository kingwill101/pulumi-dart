// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering RepositoryIamPolicy resources.
class const RepositoryIamPolicyState({
  final pulumi.Input<String?>? etag,
  final pulumi.Input<String?>? policyData,
  final pulumi.Input<String?>? project,
  final pulumi.Input<String?>? region,
  final pulumi.Input<String?>? repository,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'etag': ?etag,
      'policyData': ?policyData,
      'project': ?project,
      'region': ?region,
      'repository': ?repository,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      policyData: pulumi.decodeOptionalInput(
        map['policyData'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      repository: pulumi.decodeOptionalInput(
        map['repository'],
        pulumi.decodeString,
      ),
    );
  }
}
