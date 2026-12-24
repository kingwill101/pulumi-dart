// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_vmwareengine_v1_get_external_address_args_doc}
/// Arguments for getExternalAddress.
/// {@endtemplate}
/// {@macro pulumi_vmwareengine_v1_get_external_address_args_doc}
class const GetExternalAddressArgs({
  required final pulumi.Input<String> externalAddressId,
  required final pulumi.Input<String> location,
  required final pulumi.Input<String> privateCloudId,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'externalAddressId': externalAddressId,
      'location': location,
      'privateCloudId': privateCloudId,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      externalAddressId: pulumi.decodeInput(
        map['externalAddressId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      privateCloudId: pulumi.decodeInput(
        map['privateCloudId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
