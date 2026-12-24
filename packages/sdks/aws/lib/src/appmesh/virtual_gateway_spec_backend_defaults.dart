// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_gateway_spec_backend_defaults_client_policy.dart';

class const VirtualGatewaySpecBackendDefaults({
  /// Default client policy for virtual gateway backends. See `clientPolicy` Block for details.
  final pulumi.Input<VirtualGatewaySpecBackendDefaultsClientPolicy?>?
  clientPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualGatewaySpecBackendDefaultsClientPolicy,
            Map<String, dynamic>
          >(clientPolicy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientPolicy: pulumi.decodeOptionalObjectInput(
        map['clientPolicy'],
        VirtualGatewaySpecBackendDefaultsClientPolicy.fromMap,
      ),
    );
  }
}
