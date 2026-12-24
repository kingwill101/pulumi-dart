// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zone_account.dart';
import 'zone_meta.dart';
import 'zone_owner.dart';
import 'zone_plan.dart';
import 'zone_tenant.dart';
import 'zone_tenant_unit.dart';

/// Input properties used for looking up and filtering Zone resources.
class const ZoneState({
  final pulumi.Input<ZoneAccount?>? account,

  /// The last time proof of ownership was detected and the zone was made
  /// active.
  final pulumi.Input<String?>? activatedOn,

  /// Allows the customer to use a custom apex.
  /// *Tenants Only Configuration*.
  final pulumi.Input<String?>? cnameSuffix,

  /// When the zone was created.
  final pulumi.Input<String?>? createdOn,

  /// The interval (in seconds) from when development mode expires
  /// (positive integer) or last expired (negative integer) for the
  /// domain. If development mode has never been enabled, this value is 0.
  final pulumi.Input<double?>? developmentMode,

  /// Metadata about the zone.
  final pulumi.Input<ZoneMeta?>? meta,

  /// When the zone was last modified.
  final pulumi.Input<String?>? modifiedOn,

  /// The domain name. Per [RFC 1035](https://datatracker.ietf.org/doc/html/rfc1035#section-2.3.4) the overall zone name can be up to 253 characters, with each segment ("label") not exceeding 63 characters.
  final pulumi.Input<String?>? name,

  /// The name servers Cloudflare assigns to a zone.
  final pulumi.Input<List<String>?>? nameServers,

  /// DNS host at the time of switching to Cloudflare.
  final pulumi.Input<String?>? originalDnshost,

  /// Original name servers before moving to Cloudflare.
  final pulumi.Input<List<String>?>? originalNameServers,

  /// Registrar for the domain at the time of switching to Cloudflare.
  final pulumi.Input<String?>? originalRegistrar,

  /// The owner of the zone.
  final pulumi.Input<ZoneOwner?>? owner,

  /// Indicates whether the zone is only using Cloudflare DNS services. A
  /// true value means the zone will not receive security or performance
  /// benefits.
  final pulumi.Input<bool?>? paused,

  /// Legacy permissions based on legacy user membership information.
  final pulumi.Input<List<String>?>? permissions,

  /// A Zones subscription information.
  final pulumi.Input<ZonePlan?>? plan,

  /// The zone status on Cloudflare.
  /// Available values: "initializing", "pending", "active", "moved".
  final pulumi.Input<String?>? status,

  /// The root organizational unit that this zone belongs to (such as a tenant or organization).
  final pulumi.Input<ZoneTenant?>? tenant,

  /// The immediate parent organizational unit that this zone belongs to (such as under a tenant or sub-organization).
  final pulumi.Input<ZoneTenantUnit?>? tenantUnit,

  /// A full zone implies that DNS is hosted with Cloudflare. A partial zone is
  /// typically a partner-hosted zone or a CNAME setup.
  /// Available values: "full", "partial", "secondary", "internal".
  final pulumi.Input<String?>? type,

  /// An array of domains used for custom name servers. This is only
  /// available for Business and Enterprise plans.
  final pulumi.Input<List<String>?>? vanityNameServers,

  /// Verification key for partial zone setup.
  final pulumi.Input<String?>? verificationKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'account':
          ?pulumi.Input.mapOptionalInputValue<
            ZoneAccount,
            Map<String, dynamic>
          >(account, (value) => value.toMap()),
      'activatedOn': ?activatedOn,
      'cnameSuffix': ?cnameSuffix,
      'createdOn': ?createdOn,
      'developmentMode': ?developmentMode,
      'meta':
          ?pulumi.Input.mapOptionalInputValue<ZoneMeta, Map<String, dynamic>>(
            meta,
            (value) => value.toMap(),
          ),
      'modifiedOn': ?modifiedOn,
      'name': ?name,
      'nameServers': ?nameServers,
      'originalDnshost': ?originalDnshost,
      'originalNameServers': ?originalNameServers,
      'originalRegistrar': ?originalRegistrar,
      'owner':
          ?pulumi.Input.mapOptionalInputValue<ZoneOwner, Map<String, dynamic>>(
            owner,
            (value) => value.toMap(),
          ),
      'paused': ?paused,
      'permissions': ?permissions,
      'plan':
          ?pulumi.Input.mapOptionalInputValue<ZonePlan, Map<String, dynamic>>(
            plan,
            (value) => value.toMap(),
          ),
      'status': ?status,
      'tenant':
          ?pulumi.Input.mapOptionalInputValue<ZoneTenant, Map<String, dynamic>>(
            tenant,
            (value) => value.toMap(),
          ),
      'tenantUnit':
          ?pulumi.Input.mapOptionalInputValue<
            ZoneTenantUnit,
            Map<String, dynamic>
          >(tenantUnit, (value) => value.toMap()),
      'type': ?type,
      'vanityNameServers': ?vanityNameServers,
      'verificationKey': ?verificationKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      account: pulumi.decodeOptionalObjectInput(
        map['account'],
        ZoneAccount.fromMap,
      ),
      activatedOn: pulumi.decodeOptionalInput(
        map['activatedOn'],
        pulumi.decodeString,
      ),
      cnameSuffix: pulumi.decodeOptionalInput(
        map['cnameSuffix'],
        pulumi.decodeString,
      ),
      createdOn: pulumi.decodeOptionalInput(
        map['createdOn'],
        pulumi.decodeString,
      ),
      developmentMode: pulumi.decodeOptionalInput(
        map['developmentMode'],
        pulumi.decodeNumber,
      ),
      meta: pulumi.decodeOptionalObjectInput(map['meta'], ZoneMeta.fromMap),
      modifiedOn: pulumi.decodeOptionalInput(
        map['modifiedOn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nameServers: pulumi.decodeOptionalInput(
        map['nameServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      originalDnshost: pulumi.decodeOptionalInput(
        map['originalDnshost'],
        pulumi.decodeString,
      ),
      originalNameServers: pulumi.decodeOptionalInput(
        map['originalNameServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      originalRegistrar: pulumi.decodeOptionalInput(
        map['originalRegistrar'],
        pulumi.decodeString,
      ),
      owner: pulumi.decodeOptionalObjectInput(map['owner'], ZoneOwner.fromMap),
      paused: pulumi.decodeOptionalInput(map['paused'], pulumi.decodeBool),
      permissions: pulumi.decodeOptionalInput(
        map['permissions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      plan: pulumi.decodeOptionalObjectInput(map['plan'], ZonePlan.fromMap),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tenant: pulumi.decodeOptionalObjectInput(
        map['tenant'],
        ZoneTenant.fromMap,
      ),
      tenantUnit: pulumi.decodeOptionalObjectInput(
        map['tenantUnit'],
        ZoneTenantUnit.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      vanityNameServers: pulumi.decodeOptionalInput(
        map['vanityNameServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      verificationKey: pulumi.decodeOptionalInput(
        map['verificationKey'],
        pulumi.decodeString,
      ),
    );
  }
}
