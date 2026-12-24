// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_lambda_layer_version_permission_layer_version_permission_args_doc}
/// The set of arguments for LayerVersionPermission.
/// {@endtemplate}
/// {@macro pulumi_lambda_layer_version_permission_layer_version_permission_args_doc}
class const LayerVersionPermissionArgs({
  /// Action that will be allowed. `lambda:GetLayerVersion` is the standard value for layer access.
  required final pulumi.Input<String> action,

  /// Name or ARN of the Lambda Layer.
  required final pulumi.Input<String> layerName,

  /// AWS Organization ID that should be able to use your Lambda Layer. `principal` should be set to `*` when `organizationId` is provided.
  final pulumi.Input<String?>? organizationId,

  /// AWS account ID that should be able to use your Lambda Layer. Use `*` to share with all AWS accounts.
  required final pulumi.Input<String> principal,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Whether to retain the permission when the resource is destroyed. Default is `false`.
  final pulumi.Input<bool?>? skipDestroy,

  /// Unique identifier for the permission statement.
  required final pulumi.Input<String> statementId,

  /// Version of Lambda Layer to grant access to. Note: permissions only apply to a single version of a layer.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<int> versionNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'layerName': layerName,
      'organizationId': ?organizationId,
      'principal': principal,
      'region': ?region,
      'skipDestroy': ?skipDestroy,
      'statementId': statementId,
      'versionNumber': versionNumber,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      layerName: pulumi.decodeInput(map['layerName'], pulumi.decodeString),
      organizationId: pulumi.decodeOptionalInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      principal: pulumi.decodeInput(map['principal'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      skipDestroy: pulumi.decodeOptionalInput(
        map['skipDestroy'],
        pulumi.decodeBool,
      ),
      statementId: pulumi.decodeInput(map['statementId'], pulumi.decodeString),
      versionNumber: pulumi.decodeInput(map['versionNumber'], pulumi.decodeInt),
    );
  }
}
