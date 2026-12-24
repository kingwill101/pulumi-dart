// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_node_spec_backend_defaults_client_policy.dart';

class const VirtualNodeSpecBackendDefaults({
  /// Default client policy for virtual service backends. See `spec.backend_defaults.client_policy` Block for details.
  final pulumi.Input<VirtualNodeSpecBackendDefaultsClientPolicy?>? clientPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNodeSpecBackendDefaultsClientPolicy,
            Map<String, dynamic>
          >(clientPolicy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientPolicy: pulumi.decodeOptionalObjectInput(
        map['clientPolicy'],
        VirtualNodeSpecBackendDefaultsClientPolicy.fromMap,
      ),
    );
  }
}
