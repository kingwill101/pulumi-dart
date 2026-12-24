// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_agent_platform_agents_by_openai_api_key_agent_template_model_agreement.dart';
import 'get_agent_platform_agents_by_openai_api_key_agent_template_model_version.dart';

class const GetAgentPlatformAgentsByOpenaiApiKeyAgentTemplateModel({
  /// Agreement information for the model
  final pulumi.Input<
    List<GetAgentPlatformAgentsByOpenaiApiKeyAgentTemplateModelAgreement>?
  >?
  agreements,

  /// Created At timestamp for the Knowledge Base
  required final pulumi.Input<String> createdAt,

  /// Inference name of the model
  final pulumi.Input<String?>? inferenceName,

  /// Infernce version of the model
  final pulumi.Input<String?>? inferenceVersion,

  /// Indicates if the Model Base is foundational
  final pulumi.Input<bool?>? isFoundational,

  /// Name of the Knowledge Base
  final pulumi.Input<String?>? name,

  /// Parent UUID of the Model
  final pulumi.Input<String?>? parentUuid,

  /// Provider of the Model
  final pulumi.Input<String?>? provider,

  /// Timestamp when the Knowledge Base was updated
  required final pulumi.Input<String> updatedAt,

  /// Indicates if the Model upload is complete
  final pulumi.Input<bool?>? uploadComplete,

  /// URL of the Model
  final pulumi.Input<String?>? url,

  /// List of Usecases for the Model
  final pulumi.Input<List<String>?>? usecases,

  /// URL of the Model
  final pulumi.Input<
    List<GetAgentPlatformAgentsByOpenaiApiKeyAgentTemplateModelVersion>?
  >?
  versions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agreements':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              GetAgentPlatformAgentsByOpenaiApiKeyAgentTemplateModelAgreement
            >,
            List<Map<String, dynamic>>
          >(
            agreements,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentsByOpenaiApiKeyAgentTemplateModelAgreement,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'createdAt': createdAt,
      'inferenceName': ?inferenceName,
      'inferenceVersion': ?inferenceVersion,
      'isFoundational': ?isFoundational,
      'name': ?name,
      'parentUuid': ?parentUuid,
      'provider': ?provider,
      'updatedAt': updatedAt,
      'uploadComplete': ?uploadComplete,
      'url': ?url,
      'usecases': ?usecases,
      'versions':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAgentPlatformAgentsByOpenaiApiKeyAgentTemplateModelVersion>,
            List<Map<String, dynamic>>
          >(
            versions,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentsByOpenaiApiKeyAgentTemplateModelVersion,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agreements: pulumi.decodeOptionalInput(
        map['agreements'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentsByOpenaiApiKeyAgentTemplateModelAgreement
              .fromMap,
        ),
      ),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      inferenceName: pulumi.decodeOptionalInput(
        map['inferenceName'],
        pulumi.decodeString,
      ),
      inferenceVersion: pulumi.decodeOptionalInput(
        map['inferenceVersion'],
        pulumi.decodeString,
      ),
      isFoundational: pulumi.decodeOptionalInput(
        map['isFoundational'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parentUuid: pulumi.decodeOptionalInput(
        map['parentUuid'],
        pulumi.decodeString,
      ),
      provider: pulumi.decodeOptionalInput(
        map['provider'],
        pulumi.decodeString,
      ),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
      uploadComplete: pulumi.decodeOptionalInput(
        map['uploadComplete'],
        pulumi.decodeBool,
      ),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
      usecases: pulumi.decodeOptionalInput(
        map['usecases'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      versions: pulumi.decodeOptionalInput(
        map['versions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentsByOpenaiApiKeyAgentTemplateModelVersion.fromMap,
        ),
      ),
    );
  }
}
