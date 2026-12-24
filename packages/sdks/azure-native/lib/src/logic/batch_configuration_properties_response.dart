// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'batch_release_criteria_response.dart';

/// The batch configuration properties definition.
class const BatchConfigurationPropertiesResponse({
  /// The name of the batch group.
  required final pulumi.Input<String> batchGroupName,

  /// The artifact changed time.
  final pulumi.Input<String?>? changedTime,

  /// The artifact creation time.
  final pulumi.Input<String?>? createdTime,
  final pulumi.Input<dynamic>? metadata,

  /// The batch release criteria.
  required final pulumi.Input<BatchReleaseCriteriaResponse> releaseCriteria,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'batchGroupName': batchGroupName,
      'changedTime': ?changedTime,
      'createdTime': ?createdTime,
      'metadata': ?metadata,
      'releaseCriteria':
          pulumi.Input.mapInputValue<
            BatchReleaseCriteriaResponse,
            Map<String, dynamic>
          >(releaseCriteria, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      batchGroupName: pulumi.decodeInput(
        map['batchGroupName'],
        pulumi.decodeString,
      ),
      changedTime: pulumi.decodeOptionalInput(
        map['changedTime'],
        pulumi.decodeString,
      ),
      createdTime: pulumi.decodeOptionalInput(
        map['createdTime'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeOptionalInput(map['metadata'], (value) => value),
      releaseCriteria: pulumi.decodeObjectInput(
        map['releaseCriteria'],
        BatchReleaseCriteriaResponse.fromMap,
      ),
    );
  }
}
