// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_rag_engine_config_rag_managed_db_config.dart';

/// Input properties used for looking up and filtering AiRagEngineConfig resources.
class const AiRagEngineConfigState({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The resource name of the Dataset. This value is set by Google.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Required. The config of the RagManagedDb used by RagEngine.
  /// Structure is documented below.
  final pulumi.Input<AiRagEngineConfigRagManagedDbConfig?>? ragManagedDbConfig,

  /// The region of the RagEngineConfig. eg us-central1
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'name': ?name,
      'project': ?project,
      'ragManagedDbConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AiRagEngineConfigRagManagedDbConfig,
            Map<String, dynamic>
          >(ragManagedDbConfig, (value) => value.toMap()),
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      ragManagedDbConfig: pulumi.decodeOptionalObjectInput(
        map['ragManagedDbConfig'],
        AiRagEngineConfigRagManagedDbConfig.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
