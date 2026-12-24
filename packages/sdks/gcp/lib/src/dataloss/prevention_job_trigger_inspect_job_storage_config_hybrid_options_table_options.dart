// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_job_trigger_inspect_job_storage_config_hybrid_options_table_options_identifying_field.dart';

class const PreventionJobTriggerInspectJobStorageConfigHybridOptionsTableOptions({
  /// The columns that are the primary keys for table objects included in ContentItem. A copy of this
  /// cell's value will stored alongside alongside each finding so that the finding can be traced to
  /// the specific row it came from. No more than 3 may be provided.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      PreventionJobTriggerInspectJobStorageConfigHybridOptionsTableOptionsIdentifyingField
    >?
  >?
  identifyingFields,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identifyingFields':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              PreventionJobTriggerInspectJobStorageConfigHybridOptionsTableOptionsIdentifyingField
            >,
            List<Map<String, dynamic>>
          >(
            identifyingFields,
            (value) =>
                pulumi.Input.encodeList<
                  PreventionJobTriggerInspectJobStorageConfigHybridOptionsTableOptionsIdentifyingField,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identifyingFields: pulumi.decodeOptionalInput(
        map['identifyingFields'],
        (value) => pulumi.decodeObjectList(
          value,
          PreventionJobTriggerInspectJobStorageConfigHybridOptionsTableOptionsIdentifyingField
              .fromMap,
        ),
      ),
    );
  }
}
