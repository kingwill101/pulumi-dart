// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_partition_names.dart';

class const EnergyServiceProperties({
  final pulumi.Input<String?>? authAppId,
  final pulumi.Input<List<DataPartitionNames>?>? dataPartitionNames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authAppId': ?authAppId,
      'dataPartitionNames':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataPartitionNames>,
            List<Map<String, dynamic>>
          >(
            dataPartitionNames,
            (value) =>
                pulumi.Input.encodeList<
                  DataPartitionNames,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
        (value) => pulumi.decodeObjectList(value, DataPartitionNames.fromMap),
      ),
    );
  }
}
