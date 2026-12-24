// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_managed_server_ca_ca_cert.dart';

class const ClusterManagedServerCa({
  /// (Output)
  /// The PEM encoded CA certificate chains for redis managed server authentication
  /// Structure is documented below.
  final pulumi.Input<List<ClusterManagedServerCaCaCert>?>? caCerts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caCerts':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterManagedServerCaCaCert>,
            List<Map<String, dynamic>>
          >(
            caCerts,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterManagedServerCaCaCert,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caCerts: pulumi.decodeOptionalInput(
        map['caCerts'],
        (value) => pulumi.decodeObjectList(
          value,
          ClusterManagedServerCaCaCert.fromMap,
        ),
      ),
    );
  }
}
