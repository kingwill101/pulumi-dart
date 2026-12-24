// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_record_set_dns_v1beta2.dart';

/// {@template pulumi_dns_v1beta2_change_dns_v1beta2_args_doc}
/// The set of arguments for Change.
/// {@endtemplate}
/// {@macro pulumi_dns_v1beta2_change_dns_v1beta2_args_doc}
class const ChangeDnsV1beta2Args({
  /// Which ResourceRecordSets to add?
  final pulumi.Input<List<ResourceRecordSetDnsV1beta2>?>? additions,

  /// For mutating operation requests only. An optional identifier specified by the client. Must be unique for operation resources in the Operations collection.
  final pulumi.Input<String?>? clientOperationId,

  /// Which ResourceRecordSets to remove? Must match existing data exactly.
  final pulumi.Input<List<ResourceRecordSetDnsV1beta2>?>? deletions,

  /// If the DNS queries for the zone will be served.
  final pulumi.Input<bool?>? isServing,
  final pulumi.Input<String?>? kind,
  required final pulumi.Input<String> managedZone,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceRecordSetDnsV1beta2>,
            List<Map<String, dynamic>>
          >(
            additions,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceRecordSetDnsV1beta2,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'clientOperationId': ?clientOperationId,
      'deletions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceRecordSetDnsV1beta2>,
            List<Map<String, dynamic>>
          >(
            deletions,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceRecordSetDnsV1beta2,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'isServing': ?isServing,
      'kind': ?kind,
      'managedZone': managedZone,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additions: pulumi.decodeOptionalInput(
        map['additions'],
        (value) =>
            pulumi.decodeObjectList(value, ResourceRecordSetDnsV1beta2.fromMap),
      ),
      clientOperationId: pulumi.decodeOptionalInput(
        map['clientOperationId'],
        pulumi.decodeString,
      ),
      deletions: pulumi.decodeOptionalInput(
        map['deletions'],
        (value) =>
            pulumi.decodeObjectList(value, ResourceRecordSetDnsV1beta2.fromMap),
      ),
      isServing: pulumi.decodeOptionalInput(
        map['isServing'],
        pulumi.decodeBool,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      managedZone: pulumi.decodeInput(map['managedZone'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
