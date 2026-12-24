// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dns_zone_peering_config.dart';

/// {@template pulumi_apigee_dns_zone_dns_zone_args_doc}
/// The set of arguments for DnsZone.
/// {@endtemplate}
/// {@macro pulumi_apigee_dns_zone_dns_zone_args_doc}
class const DnsZoneArgs({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Description for the zone.
  required final pulumi.Input<String> description,

  /// ID of the dns zone.
  required final pulumi.Input<String> dnsZoneId,

  /// Doamin for the zone.
  required final pulumi.Input<String> domain,

  /// The Apigee Organization associated with the Apigee instance,
  /// in the format `organizations/{{org_name}}`.
  required final pulumi.Input<String> orgId,

  /// Peering zone config
  /// Structure is documented below.
  required final pulumi.Input<DnsZonePeeringConfig> peeringConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'description': description,
      'dnsZoneId': dnsZoneId,
      'domain': domain,
      'orgId': orgId,
      'peeringConfig':
          pulumi.Input.mapInputValue<
            DnsZonePeeringConfig,
            Map<String, dynamic>
          >(peeringConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      dnsZoneId: pulumi.decodeInput(map['dnsZoneId'], pulumi.decodeString),
      domain: pulumi.decodeInput(map['domain'], pulumi.decodeString),
      orgId: pulumi.decodeInput(map['orgId'], pulumi.decodeString),
      peeringConfig: pulumi.decodeObjectInput(
        map['peeringConfig'],
        DnsZonePeeringConfig.fromMap,
      ),
    );
  }
}
