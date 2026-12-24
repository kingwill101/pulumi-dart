// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// IP security restriction on an app.
class const IpSecurityRestrictionResponse({
  /// Allow or Deny access for this IP range.
  final pulumi.Input<String?>? action,

  /// IP restriction rule description.
  final pulumi.Input<String?>? description,

  /// IP restriction rule headers.
  /// X-Forwarded-Host (https://developer.mozilla.org/en-US/docs/Web/HTTP/Headers/X-Forwarded-Host#Examples).
  /// The matching logic is ..
  /// - If the property is null or empty (default), all hosts(or lack of) are allowed.
  /// - A value is compared using ordinal-ignore-case (excluding port number).
  /// - Subdomain wildcards are permitted but don't match the root domain. For example, *.contoso.com matches the subdomain foo.contoso.com
  /// but not the root domain contoso.com or multi-level foo.bar.contoso.com
  /// - Unicode host names are allowed but are converted to Punycode for matching.
  ///
  /// X-Forwarded-For (https://developer.mozilla.org/en-US/docs/Web/HTTP/Headers/X-Forwarded-For#Examples).
  /// The matching logic is ..
  /// - If the property is null or empty (default), any forwarded-for chains (or lack of) are allowed.
  /// - If any address (excluding port number) in the chain (comma separated) matches the CIDR defined by the property.
  ///
  /// X-Azure-FDID and X-FD-HealthProbe.
  /// The matching logic is exact match.
  final pulumi.Input<Map<String, List<String>>?>? headers,

  /// IP address the security restriction is valid for.
  /// It can be in form of pure ipv4 address (required SubnetMask property) or
  /// CIDR notation such as ipv4/mask (leading bit match). For CIDR,
  /// SubnetMask property must not be specified.
  final pulumi.Input<String?>? ipAddress,

  /// IP restriction rule name.
  final pulumi.Input<String?>? name,

  /// Priority of IP restriction rule.
  final pulumi.Input<int?>? priority,

  /// Subnet mask for the range of IP addresses the restriction is valid for.
  final pulumi.Input<String?>? subnetMask,

  /// (internal) Subnet traffic tag
  final pulumi.Input<int?>? subnetTrafficTag,

  /// Defines what this IP filter will be used for. This is to support IP filtering on proxies.
  final pulumi.Input<String?>? tag,

  /// Virtual network resource id
  final pulumi.Input<String?>? vnetSubnetResourceId,

  /// (internal) Vnet traffic tag
  final pulumi.Input<int?>? vnetTrafficTag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'description': ?description,
      'headers': ?headers,
      'ipAddress': ?ipAddress,
      'name': ?name,
      'priority': ?priority,
      'subnetMask': ?subnetMask,
      'subnetTrafficTag': ?subnetTrafficTag,
      'tag': ?tag,
      'vnetSubnetResourceId': ?vnetSubnetResourceId,
      'vnetTrafficTag': ?vnetTrafficTag,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      headers: pulumi.decodeOptionalInput(
        map['headers'],
        (value) => pulumi.decodeMap(
          value,
          (value) => pulumi.decodeList(value, pulumi.decodeString),
        ),
      ),
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      subnetMask: pulumi.decodeOptionalInput(
        map['subnetMask'],
        pulumi.decodeString,
      ),
      subnetTrafficTag: pulumi.decodeOptionalInput(
        map['subnetTrafficTag'],
        pulumi.decodeInt,
      ),
      tag: pulumi.decodeOptionalInput(map['tag'], pulumi.decodeString),
      vnetSubnetResourceId: pulumi.decodeOptionalInput(
        map['vnetSubnetResourceId'],
        pulumi.decodeString,
      ),
      vnetTrafficTag: pulumi.decodeOptionalInput(
        map['vnetTrafficTag'],
        pulumi.decodeInt,
      ),
    );
  }
}
