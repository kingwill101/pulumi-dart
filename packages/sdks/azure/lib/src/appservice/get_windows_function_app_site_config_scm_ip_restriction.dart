// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_windows_function_app_site_config_scm_ip_restriction_header.dart';

class const GetWindowsFunctionAppSiteConfigScmIpRestriction({
  /// The action to take.
  required final pulumi.Input<String> action,

  /// The description of the ip restriction rule.
  required final pulumi.Input<String> description,
  required final pulumi.Input<
    List<GetWindowsFunctionAppSiteConfigScmIpRestrictionHeader>
  >
  headers,

  /// The CIDR notation of the IP or IP Range to match.
  required final pulumi.Input<String> ipAddress,

  /// The name of this Windows Function App.
  required final pulumi.Input<String> name,

  /// The priority value of this `ipRestriction`.
  required final pulumi.Input<int> priority,

  /// The Service Tag used for this IP Restriction.
  required final pulumi.Input<String> serviceTag,

  /// The subnet id which the Windows Function App is vNet Integrated with.
  required final pulumi.Input<String> virtualNetworkSubnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'description': description,
      'headers':
          pulumi.Input.mapInputValue<
            List<GetWindowsFunctionAppSiteConfigScmIpRestrictionHeader>,
            List<Map<String, dynamic>>
          >(
            headers,
            (value) =>
                pulumi.Input.encodeList<
                  GetWindowsFunctionAppSiteConfigScmIpRestrictionHeader,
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
          GetWindowsFunctionAppSiteConfigScmIpRestrictionHeader.fromMap,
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
