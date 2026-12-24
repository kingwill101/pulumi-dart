// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_managed_server_ca_ca_cert.dart';

class const GetClusterManagedServerCa({
  /// The PEM encoded CA certificate chains for redis managed server authentication
  required final pulumi.Input<List<GetClusterManagedServerCaCaCert>> caCerts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caCerts':
          pulumi.Input.mapInputValue<
            List<GetClusterManagedServerCaCaCert>,
            List<Map<String, dynamic>>
          >(
            caCerts,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterManagedServerCaCaCert,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caCerts: pulumi.decodeInput(
        map['caCerts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterManagedServerCaCaCert.fromMap,
        ),
      ),
    );
  }
}
