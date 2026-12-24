// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_cluster_ingress_profile_nginx.dart';

/// Application Routing add-on settings for the ingress profile.
class const ManagedClusterIngressProfileWebAppRouting({
  /// Resource IDs of the DNS zones to be associated with the Application Routing add-on. Used only when Application Routing add-on is enabled. Public and private DNS zones can be in different resource groups, but all public DNS zones must be in the same resource group and all private DNS zones must be in the same resource group.
  final pulumi.Input<List<String>?>? dnsZoneResourceIds,

  /// Whether to enable the Application Routing add-on.
  final pulumi.Input<bool?>? enabled,

  /// Configuration for the default NginxIngressController. See more at https://learn.microsoft.com/en-us/azure/aks/app-routing-nginx-configuration#the-default-nginx-ingress-controller.
  final pulumi.Input<ManagedClusterIngressProfileNginx?>? nginx,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsZoneResourceIds': ?dnsZoneResourceIds,
      'enabled': ?enabled,
      'nginx':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedClusterIngressProfileNginx,
            Map<String, dynamic>
          >(nginx, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsZoneResourceIds: pulumi.decodeOptionalInput(
        map['dnsZoneResourceIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      nginx: pulumi.decodeOptionalObjectInput(
        map['nginx'],
        ManagedClusterIngressProfileNginx.fromMap,
      ),
    );
  }
}
