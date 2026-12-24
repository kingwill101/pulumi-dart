// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'records_exclusive_resource_record_set.dart';
import 'records_exclusive_timeouts.dart';

/// {@template pulumi_route53_records_exclusive_records_exclusive_args_doc}
/// The set of arguments for RecordsExclusive.
/// {@endtemplate}
/// {@macro pulumi_route53_records_exclusive_records_exclusive_args_doc}
class const RecordsExclusiveArgs({
  /// A list of all resource record sets associated with the hosted zone.
  /// See `resourceRecordSet` below.
  final pulumi.Input<List<RecordsExclusiveResourceRecordSet>?>?
  resourceRecordSets,
  final pulumi.Input<RecordsExclusiveTimeouts?>? timeouts,

  /// ID of the hosted zone containing the resource record sets.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceRecordSets':
          ?pulumi.Input.mapOptionalInputValue<
            List<RecordsExclusiveResourceRecordSet>,
            List<Map<String, dynamic>>
          >(
            resourceRecordSets,
            (value) =>
                pulumi.Input.encodeList<
                  RecordsExclusiveResourceRecordSet,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            RecordsExclusiveTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'zoneId': zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceRecordSets: pulumi.decodeOptionalInput(
        map['resourceRecordSets'],
        (value) => pulumi.decodeObjectList(
          value,
          RecordsExclusiveResourceRecordSet.fromMap,
        ),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        RecordsExclusiveTimeouts.fromMap,
      ),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
