// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering LayerVersionPermission resources.
class const LayerVersionPermissionState({
  /// Action that will be allowed. `lambda:GetLayerVersion` is the standard value for layer access.
  final pulumi.Input<String?>? action,

  /// Name or ARN of the Lambda Layer.
  final pulumi.Input<String?>? layerName,

  /// AWS Organization ID that should be able to use your Lambda Layer. `principal` should be set to `*` when `organizationId` is provided.
  final pulumi.Input<String?>? organizationId,

  /// Full Lambda Layer Permission policy.
  final pulumi.Input<String?>? policy,

  /// AWS account ID that should be able to use your Lambda Layer. Use `*` to share with all AWS accounts.
  final pulumi.Input<String?>? principal,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Unique identifier for the current revision of the policy.
  final pulumi.Input<String?>? revisionId,

  /// Whether to retain the permission when the resource is destroyed. Default is `false`.
  final pulumi.Input<bool?>? skipDestroy,

  /// Unique identifier for the permission statement.
  final pulumi.Input<String?>? statementId,

  /// Version of Lambda Layer to grant access to. Note: permissions only apply to a single version of a layer.
  ///
  /// The following arguments are optional:
  final pulumi.Input<int?>? versionNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'layerName': ?layerName,
      'organizationId': ?organizationId,
      'policy': ?policy,
      'principal': ?principal,
      'region': ?region,
      'revisionId': ?revisionId,
      'skipDestroy': ?skipDestroy,
      'statementId': ?statementId,
      'versionNumber': ?versionNumber,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], pulumi.decodeString),
      layerName: pulumi.decodeOptionalInput(
        map['layerName'],
        pulumi.decodeString,
      ),
      organizationId: pulumi.decodeOptionalInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      policy: pulumi.decodeOptionalInput(map['policy'], pulumi.decodeString),
      principal: pulumi.decodeOptionalInput(
        map['principal'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      revisionId: pulumi.decodeOptionalInput(
        map['revisionId'],
        pulumi.decodeString,
      ),
      skipDestroy: pulumi.decodeOptionalInput(
        map['skipDestroy'],
        pulumi.decodeBool,
      ),
      statementId: pulumi.decodeOptionalInput(
        map['statementId'],
        pulumi.decodeString,
      ),
      versionNumber: pulumi.decodeOptionalInput(
        map['versionNumber'],
        pulumi.decodeInt,
      ),
    );
  }
}
