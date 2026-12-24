// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_partition_names_response.dart';

class const EnergyServicePropertiesResponse({
  final pulumi.Input<String?>? authAppId,
  final pulumi.Input<List<DataPartitionNamesResponse>?>? dataPartitionNames,
  required final pulumi.Input<String> dnsName,
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authAppId': ?authAppId,
      'dataPartitionNames':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataPartitionNamesResponse>,
            List<Map<String, dynamic>>
          >(
            dataPartitionNames,
            (value) =>
                pulumi.Input.encodeList<
                  DataPartitionNamesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dnsName': dnsName,
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authAppId: pulumi.decodeOptionalInput(
        map['authAppId'],
        pulumi.decodeString,
      ),
      dataPartitionNames: pulumi.decodeOptionalInput(
        map['dataPartitionNames'],
        (value) =>
            pulumi.decodeObjectList(value, DataPartitionNamesResponse.fromMap),
      ),
      dnsName: pulumi.decodeInput(map['dnsName'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
