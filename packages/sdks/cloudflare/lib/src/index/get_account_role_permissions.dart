// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_account_role_permissions_analytics.dart';
import 'get_account_role_permissions_billing.dart';
import 'get_account_role_permissions_cache_purge.dart';
import 'get_account_role_permissions_dns.dart';
import 'get_account_role_permissions_dns_records.dart';
import 'get_account_role_permissions_lb.dart';
import 'get_account_role_permissions_logs.dart';
import 'get_account_role_permissions_organization.dart';
import 'get_account_role_permissions_ssl.dart';
import 'get_account_role_permissions_waf.dart';
import 'get_account_role_permissions_zone_settings.dart';
import 'get_account_role_permissions_zones.dart';

class const GetAccountRolePermissions({
  required final pulumi.Input<GetAccountRolePermissionsAnalytics> analytics,
  required final pulumi.Input<GetAccountRolePermissionsBilling> billing,
  required final pulumi.Input<GetAccountRolePermissionsCachePurge> cachePurge,
  required final pulumi.Input<GetAccountRolePermissionsDns> dns,
  required final pulumi.Input<GetAccountRolePermissionsDnsRecords> dnsRecords,
  required final pulumi.Input<GetAccountRolePermissionsLb> lb,
  required final pulumi.Input<GetAccountRolePermissionsLogs> logs,
  required final pulumi.Input<GetAccountRolePermissionsOrganization>
  organization,
  required final pulumi.Input<GetAccountRolePermissionsSsl> ssl,
  required final pulumi.Input<GetAccountRolePermissionsWaf> waf,
  required final pulumi.Input<GetAccountRolePermissionsZoneSettings>
  zoneSettings,
  required final pulumi.Input<GetAccountRolePermissionsZones> zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'analytics':
          pulumi.Input.mapInputValue<
            GetAccountRolePermissionsAnalytics,
            Map<String, dynamic>
          >(analytics, (value) => value.toMap()),
      'billing':
          pulumi.Input.mapInputValue<
            GetAccountRolePermissionsBilling,
            Map<String, dynamic>
          >(billing, (value) => value.toMap()),
      'cachePurge':
          pulumi.Input.mapInputValue<
            GetAccountRolePermissionsCachePurge,
            Map<String, dynamic>
          >(cachePurge, (value) => value.toMap()),
      'dns':
          pulumi.Input.mapInputValue<
            GetAccountRolePermissionsDns,
            Map<String, dynamic>
          >(dns, (value) => value.toMap()),
      'dnsRecords':
          pulumi.Input.mapInputValue<
            GetAccountRolePermissionsDnsRecords,
            Map<String, dynamic>
          >(dnsRecords, (value) => value.toMap()),
      'lb':
          pulumi.Input.mapInputValue<
            GetAccountRolePermissionsLb,
            Map<String, dynamic>
          >(lb, (value) => value.toMap()),
      'logs':
          pulumi.Input.mapInputValue<
            GetAccountRolePermissionsLogs,
            Map<String, dynamic>
          >(logs, (value) => value.toMap()),
      'organization':
          pulumi.Input.mapInputValue<
            GetAccountRolePermissionsOrganization,
            Map<String, dynamic>
          >(organization, (value) => value.toMap()),
      'ssl':
          pulumi.Input.mapInputValue<
            GetAccountRolePermissionsSsl,
            Map<String, dynamic>
          >(ssl, (value) => value.toMap()),
      'waf':
          pulumi.Input.mapInputValue<
            GetAccountRolePermissionsWaf,
            Map<String, dynamic>
          >(waf, (value) => value.toMap()),
      'zoneSettings':
          pulumi.Input.mapInputValue<
            GetAccountRolePermissionsZoneSettings,
            Map<String, dynamic>
          >(zoneSettings, (value) => value.toMap()),
      'zones':
          pulumi.Input.mapInputValue<
            GetAccountRolePermissionsZones,
            Map<String, dynamic>
          >(zones, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      analytics: pulumi.decodeObjectInput(
        map['analytics'],
        GetAccountRolePermissionsAnalytics.fromMap,
      ),
      billing: pulumi.decodeObjectInput(
        map['billing'],
        GetAccountRolePermissionsBilling.fromMap,
      ),
      cachePurge: pulumi.decodeObjectInput(
        map['cachePurge'],
        GetAccountRolePermissionsCachePurge.fromMap,
      ),
      dns: pulumi.decodeObjectInput(
        map['dns'],
        GetAccountRolePermissionsDns.fromMap,
      ),
      dnsRecords: pulumi.decodeObjectInput(
        map['dnsRecords'],
        GetAccountRolePermissionsDnsRecords.fromMap,
      ),
      lb: pulumi.decodeObjectInput(
        map['lb'],
        GetAccountRolePermissionsLb.fromMap,
      ),
      logs: pulumi.decodeObjectInput(
        map['logs'],
        GetAccountRolePermissionsLogs.fromMap,
      ),
      organization: pulumi.decodeObjectInput(
        map['organization'],
        GetAccountRolePermissionsOrganization.fromMap,
      ),
      ssl: pulumi.decodeObjectInput(
        map['ssl'],
        GetAccountRolePermissionsSsl.fromMap,
      ),
      waf: pulumi.decodeObjectInput(
        map['waf'],
        GetAccountRolePermissionsWaf.fromMap,
      ),
      zoneSettings: pulumi.decodeObjectInput(
        map['zoneSettings'],
        GetAccountRolePermissionsZoneSettings.fromMap,
      ),
      zones: pulumi.decodeObjectInput(
        map['zones'],
        GetAccountRolePermissionsZones.fromMap,
      ),
    );
  }
}
