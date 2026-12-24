// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering AiEndpointIamPolicy resources.
class const AiEndpointIamPolicyState({
  final pulumi.Input<String?>? endpoint,
  final pulumi.Input<String?>? etag,
  final pulumi.Input<String?>? location,
  final pulumi.Input<String?>? policyData,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpoint': ?endpoint,
      'etag': ?etag,
      'location': ?location,
      'policyData': ?policyData,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      policyData: pulumi.decodeOptionalInput(
        map['policyData'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
