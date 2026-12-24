// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'appliance_resource_details_response.dart';
import 'data_store_utilization_details_response.dart';

/// Appliance details of the migration item.
class const ApplianceMonitoringDetailsResponse({
  /// The appliance CPU details.
  required final pulumi.Input<ApplianceResourceDetailsResponse> cpuDetails,

  /// The appliance datastore snapshot details.
  required final pulumi.Input<List<DataStoreUtilizationDetailsResponse>>
  datastoreSnapshot,

  /// The disk replication details.
  required final pulumi.Input<ApplianceResourceDetailsResponse>
  disksReplicationDetails,

  /// The ESXi NFC buffer details.
  required final pulumi.Input<ApplianceResourceDetailsResponse> esxiNfcBuffer,

  /// The appliance network bandwidth details.
  required final pulumi.Input<ApplianceResourceDetailsResponse>
  networkBandwidth,

  /// The appliance RAM details.
  required final pulumi.Input<ApplianceResourceDetailsResponse> ramDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cpuDetails':
          pulumi.Input.mapInputValue<
            ApplianceResourceDetailsResponse,
            Map<String, dynamic>
          >(cpuDetails, (value) => value.toMap()),
      'datastoreSnapshot':
          pulumi.Input.mapInputValue<
            List<DataStoreUtilizationDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            datastoreSnapshot,
            (value) =>
                pulumi.Input.encodeList<
                  DataStoreUtilizationDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'disksReplicationDetails':
          pulumi.Input.mapInputValue<
            ApplianceResourceDetailsResponse,
            Map<String, dynamic>
          >(disksReplicationDetails, (value) => value.toMap()),
      'esxiNfcBuffer':
          pulumi.Input.mapInputValue<
            ApplianceResourceDetailsResponse,
            Map<String, dynamic>
          >(esxiNfcBuffer, (value) => value.toMap()),
      'networkBandwidth':
          pulumi.Input.mapInputValue<
            ApplianceResourceDetailsResponse,
            Map<String, dynamic>
          >(networkBandwidth, (value) => value.toMap()),
      'ramDetails':
          pulumi.Input.mapInputValue<
            ApplianceResourceDetailsResponse,
            Map<String, dynamic>
          >(ramDetails, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpuDetails: pulumi.decodeObjectInput(
        map['cpuDetails'],
        ApplianceResourceDetailsResponse.fromMap,
      ),
      datastoreSnapshot: pulumi.decodeInput(
        map['datastoreSnapshot'],
        (value) => pulumi.decodeObjectList(
          value,
          DataStoreUtilizationDetailsResponse.fromMap,
        ),
      ),
      disksReplicationDetails: pulumi.decodeObjectInput(
        map['disksReplicationDetails'],
        ApplianceResourceDetailsResponse.fromMap,
      ),
      esxiNfcBuffer: pulumi.decodeObjectInput(
        map['esxiNfcBuffer'],
        ApplianceResourceDetailsResponse.fromMap,
      ),
      networkBandwidth: pulumi.decodeObjectInput(
        map['networkBandwidth'],
        ApplianceResourceDetailsResponse.fromMap,
      ),
      ramDetails: pulumi.decodeObjectInput(
        map['ramDetails'],
        ApplianceResourceDetailsResponse.fromMap,
      ),
    );
  }
}
