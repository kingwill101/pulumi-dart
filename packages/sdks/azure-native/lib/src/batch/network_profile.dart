// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'endpoint_access_profile.dart';

/// Network profile for Batch account, which contains network rule settings for each endpoint.
class const NetworkProfile({
  /// Network access profile for batchAccount endpoint (Batch account data plane API).
  final pulumi.Input<EndpointAccessProfile?>? accountAccess,

  /// Network access profile for nodeManagement endpoint (Batch service managing compute nodes for Batch pools).
  final pulumi.Input<EndpointAccessProfile?>? nodeManagementAccess,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountAccess':
          ?pulumi.Input.mapOptionalInputValue<
            EndpointAccessProfile,
            Map<String, dynamic>
          >(accountAccess, (value) => value.toMap()),
      'nodeManagementAccess':
          ?pulumi.Input.mapOptionalInputValue<
            EndpointAccessProfile,
            Map<String, dynamic>
          >(nodeManagementAccess, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountAccess: pulumi.decodeOptionalObjectInput(
        map['accountAccess'],
        EndpointAccessProfile.fromMap,
      ),
      nodeManagementAccess: pulumi.decodeOptionalObjectInput(
        map['nodeManagementAccess'],
        EndpointAccessProfile.fromMap,
      ),
    );
  }
}
