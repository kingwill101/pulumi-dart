// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_connectivity_directory_service_filter.dart';

/// {@template pulumi_index_get_connectivity_directory_service_get_connectivity_directory_service_args_doc}
/// Arguments for getConnectivityDirectoryService.
/// {@endtemplate}
/// {@macro pulumi_index_get_connectivity_directory_service_get_connectivity_directory_service_args_doc}
class const GetConnectivityDirectoryServiceArgs({
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<GetConnectivityDirectoryServiceFilter?>? filter,
  final pulumi.Input<String?>? serviceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetConnectivityDirectoryServiceFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'serviceId': ?serviceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetConnectivityDirectoryServiceFilter.fromMap,
      ),
      serviceId: pulumi.decodeOptionalInput(
        map['serviceId'],
        pulumi.decodeString,
      ),
    );
  }
}
