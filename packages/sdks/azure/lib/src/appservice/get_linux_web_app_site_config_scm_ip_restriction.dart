// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_linux_web_app_site_config_scm_ip_restriction_header.dart';

class const GetLinuxWebAppSiteConfigScmIpRestriction({
  /// A `action` block as defined above.
  required final pulumi.Input<String> action,

  /// The description of the ip restriction rule.
  required final pulumi.Input<String> description,
  required final pulumi.Input<
    List<GetLinuxWebAppSiteConfigScmIpRestrictionHeader>
  >
  headers,

  /// The CIDR notation of the IP or IP Range to match.
  required final pulumi.Input<String> ipAddress,

  /// The name of this Linux Web App.
  required final pulumi.Input<String> name,

  /// The priority value of this `ipRestriction`.
  required final pulumi.Input<int> priority,

  /// The Service Tag used for this IP Restriction.
  required final pulumi.Input<String> serviceTag,

  /// The subnet id which the Linux Web App is vNet Integrated with.
  required final pulumi.Input<String> virtualNetworkSubnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'description': description,
      'headers':
          pulumi.Input.mapInputValue<
            List<GetLinuxWebAppSiteConfigScmIpRestrictionHeader>,
            List<Map<String, dynamic>>
          >(
            headers,
            (value) =>
                pulumi.Input.encodeList<
                  GetLinuxWebAppSiteConfigScmIpRestrictionHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ipAddress': ipAddress,
      'name': name,
      'priority': priority,
      'serviceTag': serviceTag,
      'virtualNetworkSubnetId': virtualNetworkSubnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      headers: pulumi.decodeInput(
        map['headers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLinuxWebAppSiteConfigScmIpRestrictionHeader.fromMap,
        ),
      ),
      ipAddress: pulumi.decodeInput(map['ipAddress'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      serviceTag: pulumi.decodeInput(map['serviceTag'], pulumi.decodeString),
      virtualNetworkSubnetId: pulumi.decodeInput(
        map['virtualNetworkSubnetId'],
        pulumi.decodeString,
      ),
    );
  }
}
