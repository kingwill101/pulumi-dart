// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_managed_server_ca_ca_cert.dart';

class const InstanceManagedServerCa({
  /// (Output)
  /// The PEM encoded CA certificate chains for managed server authentication
  /// Structure is documented below.
  final pulumi.Input<List<InstanceManagedServerCaCaCert>?>? caCerts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caCerts':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceManagedServerCaCaCert>,
            List<Map<String, dynamic>>
          >(
            caCerts,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceManagedServerCaCaCert,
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
          InstanceManagedServerCaCaCert.fromMap,
        ),
      ),
    );
  }
}
