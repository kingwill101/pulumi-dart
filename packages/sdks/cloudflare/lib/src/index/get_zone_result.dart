// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zone_account.dart';
import 'get_zone_filter.dart';
import 'get_zone_meta.dart';
import 'get_zone_owner.dart';
import 'get_zone_plan.dart';
import 'get_zone_tenant.dart';
import 'get_zone_tenant_unit.dart';

/// Result data returned by getZone.
class const GetZoneResult({
  final GetZoneAccount? account,
  final String? activatedOn,
  final String? cnameSuffix,
  final String? createdOn,
  final double? developmentMode,
  final GetZoneFilter? filter,
  final String? id,
  final GetZoneMeta? meta,
  final String? modifiedOn,
  final String? name,
  final List<String>? nameServers,
  final String? originalDnshost,
  final List<String>? originalNameServers,
  final String? originalRegistrar,
  final GetZoneOwner? owner,
  final bool? paused,
  final List<String>? permissions,
  final GetZonePlan? plan,
  final String? status,
  final GetZoneTenant? tenant,
  final GetZoneTenantUnit? tenantUnit,
  final String? type,
  final List<String>? vanityNameServers,
  final String? verificationKey,
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'account': ?account?.toMap(),
      'activatedOn': ?activatedOn,
      'cnameSuffix': ?cnameSuffix,
      'createdOn': ?createdOn,
      'developmentMode': ?developmentMode,
      'filter': ?filter?.toMap(),
      'id': ?id,
      'meta': ?meta?.toMap(),
      'modifiedOn': ?modifiedOn,
      'name': ?name,
      'nameServers': ?nameServers,
      'originalDnshost': ?originalDnshost,
      'originalNameServers': ?originalNameServers,
      'originalRegistrar': ?originalRegistrar,
      'owner': ?owner?.toMap(),
      'paused': ?paused,
      'permissions': ?permissions,
      'plan': ?plan?.toMap(),
      'status': ?status,
      'tenant': ?tenant?.toMap(),
      'tenantUnit': ?tenantUnit?.toMap(),
      'type': ?type,
      'vanityNameServers': ?vanityNameServers,
      'verificationKey': ?verificationKey,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      account: pulumi.decodeNullableObject(
        map['account'],
        GetZoneAccount.fromMap,
      ),
      activatedOn: pulumi.decodeOptional(
        map['activatedOn'],
        pulumi.decodeString,
      ),
      cnameSuffix: pulumi.decodeOptional(
        map['cnameSuffix'],
        pulumi.decodeString,
      ),
      createdOn: pulumi.decodeOptional(map['createdOn'], pulumi.decodeString),
      developmentMode: pulumi.decodeOptional(
        map['developmentMode'],
        pulumi.decodeNumber,
      ),
      filter: pulumi.decodeNullableObject(map['filter'], GetZoneFilter.fromMap),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      meta: pulumi.decodeNullableObject(map['meta'], GetZoneMeta.fromMap),
      modifiedOn: pulumi.decodeOptional(map['modifiedOn'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nameServers: pulumi.decodeOptional(
        map['nameServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      originalDnshost: pulumi.decodeOptional(
        map['originalDnshost'],
        pulumi.decodeString,
      ),
      originalNameServers: pulumi.decodeOptional(
        map['originalNameServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      originalRegistrar: pulumi.decodeOptional(
        map['originalRegistrar'],
        pulumi.decodeString,
      ),
      owner: pulumi.decodeNullableObject(map['owner'], GetZoneOwner.fromMap),
      paused: pulumi.decodeOptional(map['paused'], pulumi.decodeBool),
      permissions: pulumi.decodeOptional(
        map['permissions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      plan: pulumi.decodeNullableObject(map['plan'], GetZonePlan.fromMap),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      tenant: pulumi.decodeNullableObject(map['tenant'], GetZoneTenant.fromMap),
      tenantUnit: pulumi.decodeNullableObject(
        map['tenantUnit'],
        GetZoneTenantUnit.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      vanityNameServers: pulumi.decodeOptional(
        map['vanityNameServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      verificationKey: pulumi.decodeOptional(
        map['verificationKey'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
