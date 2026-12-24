// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'compensation_entry_jobs_v4.dart';

/// Job compensation details.
class const CompensationInfoJobsV4({
  /// Job compensation information. At most one entry can be of type CompensationInfo.CompensationType.BASE, which is referred as **base compensation entry** for the job.
  final pulumi.Input<List<CompensationEntryJobsV4>?>? entries,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'entries':
          ?pulumi.Input.mapOptionalInputValue<
            List<CompensationEntryJobsV4>,
            List<Map<String, dynamic>>
          >(
            entries,
            (value) =>
                pulumi.Input.encodeList<
                  CompensationEntryJobsV4,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      entries: pulumi.decodeOptionalInput(
        map['entries'],
        (value) =>
            pulumi.decodeObjectList(value, CompensationEntryJobsV4.fromMap),
      ),
    );
  }
}
