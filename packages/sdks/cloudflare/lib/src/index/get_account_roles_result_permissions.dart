// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_account_roles_result_permissions_analytics.dart';
import 'get_account_roles_result_permissions_billing.dart';
import 'get_account_roles_result_permissions_cache_purge.dart';
import 'get_account_roles_result_permissions_dns.dart';
import 'get_account_roles_result_permissions_dns_records.dart';
import 'get_account_roles_result_permissions_lb.dart';
import 'get_account_roles_result_permissions_logs.dart';
import 'get_account_roles_result_permissions_organization.dart';
import 'get_account_roles_result_permissions_ssl.dart';
import 'get_account_roles_result_permissions_waf.dart';
import 'get_account_roles_result_permissions_zone_settings.dart';
import 'get_account_roles_result_permissions_zones.dart';

class const GetAccountRolesResultPermissions({
  required final pulumi.Input<GetAccountRolesResultPermissionsAnalytics>
  analytics,
  required final pulumi.Input<GetAccountRolesResultPermissionsBilling> billing,
  required final pulumi.Input<GetAccountRolesResultPermissionsCachePurge>
  cachePurge,
  required final pulumi.Input<GetAccountRolesResultPermissionsDns> dns,
  required final pulumi.Input<GetAccountRolesResultPermissionsDnsRecords>
  dnsRecords,
  required final pulumi.Input<GetAccountRolesResultPermissionsLb> lb,
  required final pulumi.Input<GetAccountRolesResultPermissionsLogs> logs,
  required final pulumi.Input<GetAccountRolesResultPermissionsOrganization>
  organization,
  required final pulumi.Input<GetAccountRolesResultPermissionsSsl> ssl,
  required final pulumi.Input<GetAccountRolesResultPermissionsWaf> waf,
  required final pulumi.Input<GetAccountRolesResultPermissionsZoneSettings>
  zoneSettings,
  required final pulumi.Input<GetAccountRolesResultPermissionsZones> zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'analytics':
          pulumi.Input.mapInputValue<
            GetAccountRolesResultPermissionsAnalytics,
            Map<String, dynamic>
          >(analytics, (value) => value.toMap()),
      'billing':
          pulumi.Input.mapInputValue<
            GetAccountRolesResultPermissionsBilling,
            Map<String, dynamic>
          >(billing, (value) => value.toMap()),
      'cachePurge':
          pulumi.Input.mapInputValue<
            GetAccountRolesResultPermissionsCachePurge,
            Map<String, dynamic>
          >(cachePurge, (value) => value.toMap()),
      'dns':
          pulumi.Input.mapInputValue<
            GetAccountRolesResultPermissionsDns,
            Map<String, dynamic>
          >(dns, (value) => value.toMap()),
      'dnsRecords':
          pulumi.Input.mapInputValue<
            GetAccountRolesResultPermissionsDnsRecords,
            Map<String, dynamic>
          >(dnsRecords, (value) => value.toMap()),
      'lb':
          pulumi.Input.mapInputValue<
            GetAccountRolesResultPermissionsLb,
            Map<String, dynamic>
          >(lb, (value) => value.toMap()),
      'logs':
          pulumi.Input.mapInputValue<
            GetAccountRolesResultPermissionsLogs,
            Map<String, dynamic>
          >(logs, (value) => value.toMap()),
      'organization':
          pulumi.Input.mapInputValue<
            GetAccountRolesResultPermissionsOrganization,
            Map<String, dynamic>
          >(organization, (value) => value.toMap()),
      'ssl':
          pulumi.Input.mapInputValue<
            GetAccountRolesResultPermissionsSsl,
            Map<String, dynamic>
          >(ssl, (value) => value.toMap()),
      'waf':
          pulumi.Input.mapInputValue<
            GetAccountRolesResultPermissionsWaf,
            Map<String, dynamic>
          >(waf, (value) => value.toMap()),
      'zoneSettings':
          pulumi.Input.mapInputValue<
            GetAccountRolesResultPermissionsZoneSettings,
            Map<String, dynamic>
          >(zoneSettings, (value) => value.toMap()),
      'zones':
          pulumi.Input.mapInputValue<
            GetAccountRolesResultPermissionsZones,
            Map<String, dynamic>
          >(zones, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      analytics: pulumi.decodeObjectInput(
        map['analytics'],
        GetAccountRolesResultPermissionsAnalytics.fromMap,
      ),
      billing: pulumi.decodeObjectInput(
        map['billing'],
        GetAccountRolesResultPermissionsBilling.fromMap,
      ),
      cachePurge: pulumi.decodeObjectInput(
        map['cachePurge'],
        GetAccountRolesResultPermissionsCachePurge.fromMap,
      ),
      dns: pulumi.decodeObjectInput(
        map['dns'],
        GetAccountRolesResultPermissionsDns.fromMap,
      ),
      dnsRecords: pulumi.decodeObjectInput(
        map['dnsRecords'],
        GetAccountRolesResultPermissionsDnsRecords.fromMap,
      ),
      lb: pulumi.decodeObjectInput(
        map['lb'],
        GetAccountRolesResultPermissionsLb.fromMap,
      ),
      logs: pulumi.decodeObjectInput(
        map['logs'],
        GetAccountRolesResultPermissionsLogs.fromMap,
      ),
      organization: pulumi.decodeObjectInput(
        map['organization'],
        GetAccountRolesResultPermissionsOrganization.fromMap,
      ),
      ssl: pulumi.decodeObjectInput(
        map['ssl'],
        GetAccountRolesResultPermissionsSsl.fromMap,
      ),
      waf: pulumi.decodeObjectInput(
        map['waf'],
        GetAccountRolesResultPermissionsWaf.fromMap,
      ),
      zoneSettings: pulumi.decodeObjectInput(
        map['zoneSettings'],
        GetAccountRolesResultPermissionsZoneSettings.fromMap,
      ),
      zones: pulumi.decodeObjectInput(
        map['zones'],
        GetAccountRolesResultPermissionsZones.fromMap,
      ),
    );
  }
}
