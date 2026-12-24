// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_terraform_blueprint_git_source.dart';
import 'deployment_terraform_blueprint_input_value.dart';

class const DeploymentTerraformBlueprint({
  /// URI of a GCS object containing the zipped Terraform blueprint.
  final pulumi.Input<String?>? gcsSource,

  /// Public Git repository containing the blueprint.
  /// Structure is documented below.
  final pulumi.Input<DeploymentTerraformBlueprintGitSource?>? gitSource,

  /// Input variables for the Terraform blueprint.
  /// Structure is documented below.
  final pulumi.Input<List<DeploymentTerraformBlueprintInputValue>?>?
  inputValues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gcsSource': ?gcsSource,
      'gitSource':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentTerraformBlueprintGitSource,
            Map<String, dynamic>
          >(gitSource, (value) => value.toMap()),
      'inputValues':
          ?pulumi.Input.mapOptionalInputValue<
            List<DeploymentTerraformBlueprintInputValue>,
            List<Map<String, dynamic>>
          >(
            inputValues,
            (value) =>
                pulumi.Input.encodeList<
                  DeploymentTerraformBlueprintInputValue,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gcsSource: pulumi.decodeOptionalInput(
        map['gcsSource'],
        pulumi.decodeString,
      ),
      gitSource: pulumi.decodeOptionalObjectInput(
        map['gitSource'],
        DeploymentTerraformBlueprintGitSource.fromMap,
      ),
      inputValues: pulumi.decodeOptionalInput(
        map['inputValues'],
        (value) => pulumi.decodeObjectList(
          value,
          DeploymentTerraformBlueprintInputValue.fromMap,
        ),
      ),
    );
  }
}
