// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'delta_model_current_state_response.dart';

/// Result data returned by getInferenceGroupDeltaModelsStatusAsync.
class GetInferenceGroupDeltaModelsStatusAsyncResult {
  /// Gets or sets actual instance count.
  final int? actualInstanceCount;

  /// Gets or sets dictionary representing modelID and its current state.
  final Map<String, List<DeltaModelCurrentStateResponse>>? deltaModels;

  /// Gets or sets expected instance count.
  final int? expectedInstanceCount;

  /// Gets or sets revision ID.
  final String? revisionId;

  /// Gets or sets target base model.
  final String? targetBaseModel;

  /// Creates a new [GetInferenceGroupDeltaModelsStatusAsyncResult].
  /// [actualInstanceCount] Gets or sets actual instance count.
  /// [deltaModels] Gets or sets dictionary representing modelID and its current state.
  /// [expectedInstanceCount] Gets or sets expected instance count.
  /// [revisionId] Gets or sets revision ID.
  /// [targetBaseModel] Gets or sets target base model.
  new({
    int? actualInstanceCount,
    this.deltaModels,
    int? expectedInstanceCount,
    this.revisionId,
    this.targetBaseModel,
  }) : actualInstanceCount = actualInstanceCount ?? 0,
       expectedInstanceCount = expectedInstanceCount ?? 0;

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actualInstanceCount': ?actualInstanceCount,
      'deltaModels': ?switch (deltaModels) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeMapValues<
            List<DeltaModelCurrentStateResponse>,
            List<Map<String, dynamic>>
          >(
            guardedValue,
            (value) =>
                pulumi.Input.encodeList<
                  DeltaModelCurrentStateResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      },
      'expectedInstanceCount': ?expectedInstanceCount,
      'revisionId': ?revisionId,
      'targetBaseModel': ?targetBaseModel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actualInstanceCount: pulumi.decodeOptional(
        map['actualInstanceCount'],
        pulumi.decodeInt,
      ),
      deltaModels: pulumi.decodeOptional(
        map['deltaModels'],
        (value) => pulumi.decodeMap(
          value,
          (value) => pulumi.decodeObjectList(
            value,
            DeltaModelCurrentStateResponse.fromMap,
          ),
        ),
      ),
      expectedInstanceCount: pulumi.decodeOptional(
        map['expectedInstanceCount'],
        pulumi.decodeInt,
      ),
      revisionId: pulumi.decodeOptional(map['revisionId'], pulumi.decodeString),
      targetBaseModel: pulumi.decodeOptional(
        map['targetBaseModel'],
        pulumi.decodeString,
      ),
    );
  }
}
