// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_model.dart';
import 'deployment_sku.dart';

/// {@template pulumi_cognitive_deployment_deployment_args_doc}
/// The set of arguments for Deployment.
/// {@endtemplate}
/// {@macro pulumi_cognitive_deployment_deployment_args_doc}
class const DeploymentArgs({
  /// The ID of the Cognitive Services Account. Changing this forces a new resource to be created.
  required final pulumi.Input<String> cognitiveAccountId,

  /// Whether dynamic throttling is enabled.
  final pulumi.Input<bool?>? dynamicThrottlingEnabled,

  /// A `model` block as defined below. Changing this forces a new resource to be created.
  required final pulumi.Input<DeploymentModel> model,

  /// The name of the Cognitive Services Account Deployment. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of RAI policy.
  final pulumi.Input<String?>? raiPolicyName,

  /// A `sku` block as defined below.
  required final pulumi.Input<DeploymentSku> sku,

  /// Deployment model version upgrade option. Possible values are `OnceNewDefaultVersionAvailable`, `OnceCurrentVersionExpired`, and `NoAutoUpgrade`. Defaults to `OnceNewDefaultVersionAvailable`.
  final pulumi.Input<String?>? versionUpgradeOption,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cognitiveAccountId': cognitiveAccountId,
      'dynamicThrottlingEnabled': ?dynamicThrottlingEnabled,
      'model':
          pulumi.Input.mapInputValue<DeploymentModel, Map<String, dynamic>>(
            model,
            (value) => value.toMap(),
          ),
      'name': ?name,
      'raiPolicyName': ?raiPolicyName,
      'sku': pulumi.Input.mapInputValue<DeploymentSku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'versionUpgradeOption': ?versionUpgradeOption,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cognitiveAccountId: pulumi.decodeInput(
        map['cognitiveAccountId'],
        pulumi.decodeString,
      ),
      dynamicThrottlingEnabled: pulumi.decodeOptionalInput(
        map['dynamicThrottlingEnabled'],
        pulumi.decodeBool,
      ),
      model: pulumi.decodeObjectInput(map['model'], DeploymentModel.fromMap),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      raiPolicyName: pulumi.decodeOptionalInput(
        map['raiPolicyName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeObjectInput(map['sku'], DeploymentSku.fromMap),
      versionUpgradeOption: pulumi.decodeOptionalInput(
        map['versionUpgradeOption'],
        pulumi.decodeString,
      ),
    );
  }
}
