// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'record_set_response.dart';

/// PrivateDnsZoneConfig resource.
class const PrivateDnsZoneConfigResponse({
  /// Name of the resource that is unique within a resource group. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// The resource id of the private dns zone.
  final pulumi.Input<String?>? privateDnsZoneId,

  /// A collection of information regarding a recordSet, holding information to identify private resources.
  required final pulumi.Input<List<RecordSetResponse>> recordSets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'privateDnsZoneId': ?privateDnsZoneId,
      'recordSets':
          pulumi.Input.mapInputValue<
            List<RecordSetResponse>,
            List<Map<String, dynamic>>
          >(
            recordSets,
            (value) =>
                pulumi.Input.encodeList<
                  RecordSetResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      privateDnsZoneId: pulumi.decodeOptionalInput(
        map['privateDnsZoneId'],
        pulumi.decodeString,
      ),
      recordSets: pulumi.decodeInput(
        map['recordSets'],
        (value) => pulumi.decodeObjectList(value, RecordSetResponse.fromMap),
      ),
    );
  }
}
