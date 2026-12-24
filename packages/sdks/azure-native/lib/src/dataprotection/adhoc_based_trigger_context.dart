// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'adhoc_based_tagging_criteria.dart';

/// Adhoc trigger context
class const AdhocBasedTriggerContext({
  /// Type of the specific object - used for deserializing
  /// Expected value is 'AdhocBasedTriggerContext'.
  required final pulumi.Input<String> objectType,

  /// Tagging Criteria containing retention tag for adhoc backup.
  required final pulumi.Input<AdhocBasedTaggingCriteria> taggingCriteria,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'objectType': objectType,
      'taggingCriteria':
          pulumi.Input.mapInputValue<
            AdhocBasedTaggingCriteria,
            Map<String, dynamic>
          >(taggingCriteria, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      objectType: pulumi.decodeInput(map['objectType'], pulumi.decodeString),
      taggingCriteria: pulumi.decodeObjectInput(
        map['taggingCriteria'],
        AdhocBasedTaggingCriteria.fromMap,
      ),
    );
  }
}
