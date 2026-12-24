// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_gradientai_models_model_agreement.dart';
import 'get_gradientai_models_model_version.dart';

class const GetGradientaiModelsModel({
  /// Agreement information for the model
  required final pulumi.Input<List<GetGradientaiModelsModelAgreement>>
  agreements,

  /// Created At timestamp for the Knowledge Base
  required final pulumi.Input<String> createdAt,

  /// ID of the Knowledge Base
  required final pulumi.Input<String> id,

  /// Indicates if the Model Base is foundational
  required final pulumi.Input<bool> isFoundational,

  /// Name of the Knowledge Base
  required final pulumi.Input<String> name,

  /// Parent UUID of the Model
  required final pulumi.Input<String> parentUuid,

  /// Timestamp when the Knowledge Base was updated
  required final pulumi.Input<String> updatedAt,

  /// Indicates if the Model upload is complete
  required final pulumi.Input<bool> uploadComplete,

  /// URL of the Model
  required final pulumi.Input<String> url,

  /// UUID of the Model
  required final pulumi.Input<String> uuid,

  /// List of Versions for the Model
  required final pulumi.Input<List<GetGradientaiModelsModelVersion>> versions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agreements':
          pulumi.Input.mapInputValue<
            List<GetGradientaiModelsModelAgreement>,
            List<Map<String, dynamic>>
          >(
            agreements,
            (value) =>
                pulumi.Input.encodeList<
                  GetGradientaiModelsModelAgreement,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'createdAt': createdAt,
      'id': id,
      'isFoundational': isFoundational,
      'name': name,
      'parentUuid': parentUuid,
      'updatedAt': updatedAt,
      'uploadComplete': uploadComplete,
      'url': url,
      'uuid': uuid,
      'versions':
          pulumi.Input.mapInputValue<
            List<GetGradientaiModelsModelVersion>,
            List<Map<String, dynamic>>
          >(
            versions,
            (value) =>
                pulumi.Input.encodeList<
                  GetGradientaiModelsModelVersion,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agreements: pulumi.decodeInput(
        map['agreements'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGradientaiModelsModelAgreement.fromMap,
        ),
      ),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      isFoundational: pulumi.decodeInput(
        map['isFoundational'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      parentUuid: pulumi.decodeInput(map['parentUuid'], pulumi.decodeString),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
      uploadComplete: pulumi.decodeInput(
        map['uploadComplete'],
        pulumi.decodeBool,
      ),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
      uuid: pulumi.decodeInput(map['uuid'], pulumi.decodeString),
      versions: pulumi.decodeInput(
        map['versions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGradientaiModelsModelVersion.fromMap,
        ),
      ),
    );
  }
}
