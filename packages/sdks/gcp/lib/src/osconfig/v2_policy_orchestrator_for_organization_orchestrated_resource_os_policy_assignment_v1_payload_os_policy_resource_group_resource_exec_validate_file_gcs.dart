// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const V2PolicyOrchestratorForOrganizationOrchestratedResourceOsPolicyAssignmentV1PayloadOsPolicyResourceGroupResourceExecValidateFileGcs({
  /// Required. Bucket of the Cloud Storage object.
  required final pulumi.Input<String> bucket,

  /// Generation number of the Cloud Storage object.
  final pulumi.Input<String?>? generation,

  /// Required. Name of the Cloud Storage object.
  required final pulumi.Input<String> object_,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'generation': ?generation,
      'object': object_,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      generation: pulumi.decodeOptionalInput(
        map['generation'],
        pulumi.decodeString,
      ),
      object_: pulumi.decodeInput(map['object'], pulumi.decodeString),
    );
  }
}
