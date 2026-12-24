// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_account_members_result_role_permissions_analytics.dart';
import 'get_account_members_result_role_permissions_billing.dart';
import 'get_account_members_result_role_permissions_cache_purge.dart';
import 'get_account_members_result_role_permissions_dns.dart';
import 'get_account_members_result_role_permissions_dns_records.dart';
import 'get_account_members_result_role_permissions_lb.dart';
import 'get_account_members_result_role_permissions_logs.dart';
import 'get_account_members_result_role_permissions_organization.dart';
import 'get_account_members_result_role_permissions_ssl.dart';
import 'get_account_members_result_role_permissions_waf.dart';
import 'get_account_members_result_role_permissions_zone_settings.dart';
import 'get_account_members_result_role_permissions_zones.dart';

class const GetAccountMembersResultRolePermissions({
  required final pulumi.Input<GetAccountMembersResultRolePermissionsAnalytics>
  analytics,
  required final pulumi.Input<GetAccountMembersResultRolePermissionsBilling>
  billing,
  required final pulumi.Input<GetAccountMembersResultRolePermissionsCachePurge>
  cachePurge,
  required final pulumi.Input<GetAccountMembersResultRolePermissionsDns> dns,
  required final pulumi.Input<GetAccountMembersResultRolePermissionsDnsRecords>
  dnsRecords,
  required final pulumi.Input<GetAccountMembersResultRolePermissionsLb> lb,
  required final pulumi.Input<GetAccountMembersResultRolePermissionsLogs> logs,
  required final pulumi.Input<
    GetAccountMembersResultRolePermissionsOrganization
  >
  organization,
  required final pulumi.Input<GetAccountMembersResultRolePermissionsSsl> ssl,
  required final pulumi.Input<GetAccountMembersResultRolePermissionsWaf> waf,
  required final pulumi.Input<
    GetAccountMembersResultRolePermissionsZoneSettings
  >
  zoneSettings,
  required final pulumi.Input<GetAccountMembersResultRolePermissionsZones>
  zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'analytics':
          pulumi.Input.mapInputValue<
            GetAccountMembersResultRolePermissionsAnalytics,
            Map<String, dynamic>
          >(analytics, (value) => value.toMap()),
      'billing':
          pulumi.Input.mapInputValue<
            GetAccountMembersResultRolePermissionsBilling,
            Map<String, dynamic>
          >(billing, (value) => value.toMap()),
      'cachePurge':
          pulumi.Input.mapInputValue<
            GetAccountMembersResultRolePermissionsCachePurge,
            Map<String, dynamic>
          >(cachePurge, (value) => value.toMap()),
      'dns':
          pulumi.Input.mapInputValue<
            GetAccountMembersResultRolePermissionsDns,
            Map<String, dynamic>
          >(dns, (value) => value.toMap()),
      'dnsRecords':
          pulumi.Input.mapInputValue<
            GetAccountMembersResultRolePermissionsDnsRecords,
            Map<String, dynamic>
          >(dnsRecords, (value) => value.toMap()),
      'lb':
          pulumi.Input.mapInputValue<
            GetAccountMembersResultRolePermissionsLb,
            Map<String, dynamic>
          >(lb, (value) => value.toMap()),
      'logs':
          pulumi.Input.mapInputValue<
            GetAccountMembersResultRolePermissionsLogs,
            Map<String, dynamic>
          >(logs, (value) => value.toMap()),
      'organization':
          pulumi.Input.mapInputValue<
            GetAccountMembersResultRolePermissionsOrganization,
            Map<String, dynamic>
          >(organization, (value) => value.toMap()),
      'ssl':
          pulumi.Input.mapInputValue<
            GetAccountMembersResultRolePermissionsSsl,
            Map<String, dynamic>
          >(ssl, (value) => value.toMap()),
      'waf':
          pulumi.Input.mapInputValue<
            GetAccountMembersResultRolePermissionsWaf,
            Map<String, dynamic>
          >(waf, (value) => value.toMap()),
      'zoneSettings':
          pulumi.Input.mapInputValue<
            GetAccountMembersResultRolePermissionsZoneSettings,
            Map<String, dynamic>
          >(zoneSettings, (value) => value.toMap()),
      'zones':
          pulumi.Input.mapInputValue<
            GetAccountMembersResultRolePermissionsZones,
            Map<String, dynamic>
          >(zones, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      analytics: pulumi.decodeObjectInput(
        map['analytics'],
        GetAccountMembersResultRolePermissionsAnalytics.fromMap,
      ),
      billing: pulumi.decodeObjectInput(
        map['billing'],
        GetAccountMembersResultRolePermissionsBilling.fromMap,
      ),
      cachePurge: pulumi.decodeObjectInput(
        map['cachePurge'],
        GetAccountMembersResultRolePermissionsCachePurge.fromMap,
      ),
      dns: pulumi.decodeObjectInput(
        map['dns'],
        GetAccountMembersResultRolePermissionsDns.fromMap,
      ),
      dnsRecords: pulumi.decodeObjectInput(
        map['dnsRecords'],
        GetAccountMembersResultRolePermissionsDnsRecords.fromMap,
      ),
      lb: pulumi.decodeObjectInput(
        map['lb'],
        GetAccountMembersResultRolePermissionsLb.fromMap,
      ),
      logs: pulumi.decodeObjectInput(
        map['logs'],
        GetAccountMembersResultRolePermissionsLogs.fromMap,
      ),
      organization: pulumi.decodeObjectInput(
        map['organization'],
        GetAccountMembersResultRolePermissionsOrganization.fromMap,
      ),
      ssl: pulumi.decodeObjectInput(
        map['ssl'],
        GetAccountMembersResultRolePermissionsSsl.fromMap,
      ),
      waf: pulumi.decodeObjectInput(
        map['waf'],
        GetAccountMembersResultRolePermissionsWaf.fromMap,
      ),
      zoneSettings: pulumi.decodeObjectInput(
        map['zoneSettings'],
        GetAccountMembersResultRolePermissionsZoneSettings.fromMap,
      ),
      zones: pulumi.decodeObjectInput(
        map['zones'],
        GetAccountMembersResultRolePermissionsZones.fromMap,
      ),
    );
  }
}
