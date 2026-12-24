// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VpcEndpointServicePrivateDnsNameConfiguration({
  /// Name of the record subdomain the service provider needs to create.
  final pulumi.Input<String?>? name,

  /// State of the VPC endpoint service.
  final pulumi.Input<String?>? state,

  /// Endpoint service verification type, for example `TXT`.
  final pulumi.Input<String?>? type,

  /// Value the service provider adds to the private DNS name domain record before verification.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'state': ?state,
      'type': ?type,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
