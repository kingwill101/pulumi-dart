// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_account_member_role_permissions_analytics.dart';
import 'get_account_member_role_permissions_billing.dart';
import 'get_account_member_role_permissions_cache_purge.dart';
import 'get_account_member_role_permissions_dns.dart';
import 'get_account_member_role_permissions_dns_records.dart';
import 'get_account_member_role_permissions_lb.dart';
import 'get_account_member_role_permissions_logs.dart';
import 'get_account_member_role_permissions_organization.dart';
import 'get_account_member_role_permissions_ssl.dart';
import 'get_account_member_role_permissions_waf.dart';
import 'get_account_member_role_permissions_zone_settings.dart';
import 'get_account_member_role_permissions_zones.dart';

class const GetAccountMemberRolePermissions({
  required final pulumi.Input<GetAccountMemberRolePermissionsAnalytics>
  analytics,
  required final pulumi.Input<GetAccountMemberRolePermissionsBilling> billing,
  required final pulumi.Input<GetAccountMemberRolePermissionsCachePurge>
  cachePurge,
  required final pulumi.Input<GetAccountMemberRolePermissionsDns> dns,
  required final pulumi.Input<GetAccountMemberRolePermissionsDnsRecords>
  dnsRecords,
  required final pulumi.Input<GetAccountMemberRolePermissionsLb> lb,
  required final pulumi.Input<GetAccountMemberRolePermissionsLogs> logs,
  required final pulumi.Input<GetAccountMemberRolePermissionsOrganization>
  organization,
  required final pulumi.Input<GetAccountMemberRolePermissionsSsl> ssl,
  required final pulumi.Input<GetAccountMemberRolePermissionsWaf> waf,
  required final pulumi.Input<GetAccountMemberRolePermissionsZoneSettings>
  zoneSettings,
  required final pulumi.Input<GetAccountMemberRolePermissionsZones> zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'analytics':
          pulumi.Input.mapInputValue<
            GetAccountMemberRolePermissionsAnalytics,
            Map<String, dynamic>
          >(analytics, (value) => value.toMap()),
      'billing':
          pulumi.Input.mapInputValue<
            GetAccountMemberRolePermissionsBilling,
            Map<String, dynamic>
          >(billing, (value) => value.toMap()),
      'cachePurge':
          pulumi.Input.mapInputValue<
            GetAccountMemberRolePermissionsCachePurge,
            Map<String, dynamic>
          >(cachePurge, (value) => value.toMap()),
      'dns':
          pulumi.Input.mapInputValue<
            GetAccountMemberRolePermissionsDns,
            Map<String, dynamic>
          >(dns, (value) => value.toMap()),
      'dnsRecords':
          pulumi.Input.mapInputValue<
            GetAccountMemberRolePermissionsDnsRecords,
            Map<String, dynamic>
          >(dnsRecords, (value) => value.toMap()),
      'lb':
          pulumi.Input.mapInputValue<
            GetAccountMemberRolePermissionsLb,
            Map<String, dynamic>
          >(lb, (value) => value.toMap()),
      'logs':
          pulumi.Input.mapInputValue<
            GetAccountMemberRolePermissionsLogs,
            Map<String, dynamic>
          >(logs, (value) => value.toMap()),
      'organization':
          pulumi.Input.mapInputValue<
            GetAccountMemberRolePermissionsOrganization,
            Map<String, dynamic>
          >(organization, (value) => value.toMap()),
      'ssl':
          pulumi.Input.mapInputValue<
            GetAccountMemberRolePermissionsSsl,
            Map<String, dynamic>
          >(ssl, (value) => value.toMap()),
      'waf':
          pulumi.Input.mapInputValue<
            GetAccountMemberRolePermissionsWaf,
            Map<String, dynamic>
          >(waf, (value) => value.toMap()),
      'zoneSettings':
          pulumi.Input.mapInputValue<
            GetAccountMemberRolePermissionsZoneSettings,
            Map<String, dynamic>
          >(zoneSettings, (value) => value.toMap()),
      'zones':
          pulumi.Input.mapInputValue<
            GetAccountMemberRolePermissionsZones,
            Map<String, dynamic>
          >(zones, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      analytics: pulumi.decodeObjectInput(
        map['analytics'],
        GetAccountMemberRolePermissionsAnalytics.fromMap,
      ),
      billing: pulumi.decodeObjectInput(
        map['billing'],
        GetAccountMemberRolePermissionsBilling.fromMap,
      ),
      cachePurge: pulumi.decodeObjectInput(
        map['cachePurge'],
        GetAccountMemberRolePermissionsCachePurge.fromMap,
      ),
      dns: pulumi.decodeObjectInput(
        map['dns'],
        GetAccountMemberRolePermissionsDns.fromMap,
      ),
      dnsRecords: pulumi.decodeObjectInput(
        map['dnsRecords'],
        GetAccountMemberRolePermissionsDnsRecords.fromMap,
      ),
      lb: pulumi.decodeObjectInput(
        map['lb'],
        GetAccountMemberRolePermissionsLb.fromMap,
      ),
      logs: pulumi.decodeObjectInput(
        map['logs'],
        GetAccountMemberRolePermissionsLogs.fromMap,
      ),
      organization: pulumi.decodeObjectInput(
        map['organization'],
        GetAccountMemberRolePermissionsOrganization.fromMap,
      ),
      ssl: pulumi.decodeObjectInput(
        map['ssl'],
        GetAccountMemberRolePermissionsSsl.fromMap,
      ),
      waf: pulumi.decodeObjectInput(
        map['waf'],
        GetAccountMemberRolePermissionsWaf.fromMap,
      ),
      zoneSettings: pulumi.decodeObjectInput(
        map['zoneSettings'],
        GetAccountMemberRolePermissionsZoneSettings.fromMap,
      ),
      zones: pulumi.decodeObjectInput(
        map['zones'],
        GetAccountMemberRolePermissionsZones.fromMap,
      ),
    );
  }
}
