// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_vmwareengine_v1_get_management_dns_zone_binding_args_doc}
/// Arguments for getManagementDnsZoneBinding.
/// {@endtemplate}
/// {@macro pulumi_vmwareengine_v1_get_management_dns_zone_binding_args_doc}
class const GetManagementDnsZoneBindingArgs({
  required final pulumi.Input<String> location,
  required final pulumi.Input<String> managementDnsZoneBindingId,
  required final pulumi.Input<String> privateCloudId,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'managementDnsZoneBindingId': managementDnsZoneBindingId,
      'privateCloudId': privateCloudId,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      managementDnsZoneBindingId: pulumi.decodeInput(
        map['managementDnsZoneBindingId'],
        pulumi.decodeString,
      ),
      privateCloudId: pulumi.decodeInput(
        map['privateCloudId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
