// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigee_v1_get_nat_address_args_doc}
/// Arguments for getNatAddress.
/// {@endtemplate}
/// {@macro pulumi_apigee_v1_get_nat_address_args_doc}
class const GetNatAddressArgs({
  required final pulumi.Input<String> instanceId,
  required final pulumi.Input<String> natAddressId,
  required final pulumi.Input<String> organizationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceId': instanceId,
      'natAddressId': natAddressId,
      'organizationId': organizationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceId: pulumi.decodeInput(map['instanceId'], pulumi.decodeString),
      natAddressId: pulumi.decodeInput(
        map['natAddressId'],
        pulumi.decodeString,
      ),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
    );
  }
}
