// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_instance_managed_server_ca_ca_cert.dart';

class const GetInstanceManagedServerCa({
  /// The PEM encoded CA certificate chains for managed server authentication
  required final pulumi.Input<List<GetInstanceManagedServerCaCaCert>> caCerts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caCerts':
          pulumi.Input.mapInputValue<
            List<GetInstanceManagedServerCaCaCert>,
            List<Map<String, dynamic>>
          >(
            caCerts,
            (value) =>
                pulumi.Input.encodeList<
                  GetInstanceManagedServerCaCaCert,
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
          GetInstanceManagedServerCaCaCert.fromMap,
        ),
      ),
    );
  }
}
