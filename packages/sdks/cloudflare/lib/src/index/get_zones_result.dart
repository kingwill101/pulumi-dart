// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zones_result_account.dart';
import 'get_zones_result_meta.dart';
import 'get_zones_result_owner.dart';
import 'get_zones_result_plan.dart';
import 'get_zones_result_tenant.dart';
import 'get_zones_result_tenant_unit.dart';

class const GetZonesResult({
  /// The account the zone belongs to.
  required final pulumi.Input<GetZonesResultAccount> account,

  /// The last time proof of ownership was detected and the zone was made
  /// active.
  required final pulumi.Input<String> activatedOn,

  /// Allows the customer to use a custom apex.
  /// *Tenants Only Configuration*.
  required final pulumi.Input<String> cnameSuffix,

  /// When the zone was created.
  required final pulumi.Input<String> createdOn,

  /// The interval (in seconds) from when development mode expires
  /// (positive integer) or last expired (negative integer) for the
  /// domain. If development mode has never been enabled, this value is 0.
  required final pulumi.Input<double> developmentMode,

  /// Identifier
  required final pulumi.Input<String> id,

  /// Metadata about the zone.
  required final pulumi.Input<GetZonesResultMeta> meta,

  /// When the zone was last modified.
  required final pulumi.Input<String> modifiedOn,

  /// The domain name. Per [RFC 1035](https://datatracker.ietf.org/doc/html/rfc1035#section-2.3.4) the overall zone name can be up to 253 characters, with each segment ("label") not exceeding 63 characters.
  required final pulumi.Input<String> name,

  /// The name servers Cloudflare assigns to a zone.
  required final pulumi.Input<List<String>> nameServers,

  /// DNS host at the time of switching to Cloudflare.
  required final pulumi.Input<String> originalDnshost,

  /// Original name servers before moving to Cloudflare.
  required final pulumi.Input<List<String>> originalNameServers,

  /// Registrar for the domain at the time of switching to Cloudflare.
  required final pulumi.Input<String> originalRegistrar,

  /// The owner of the zone.
  required final pulumi.Input<GetZonesResultOwner> owner,

  /// Indicates whether the zone is only using Cloudflare DNS services. A
  /// true value means the zone will not receive security or performance
  /// benefits.
  required final pulumi.Input<bool> paused,

  /// Legacy permissions based on legacy user membership information.
  required final pulumi.Input<List<String>> permissions,

  /// A Zones subscription information.
  required final pulumi.Input<GetZonesResultPlan> plan,

  /// The zone status on Cloudflare.
  /// Available values: "initializing", "pending", "active", "moved".
  required final pulumi.Input<String> status,

  /// The root organizational unit that this zone belongs to (such as a tenant or organization).
  required final pulumi.Input<GetZonesResultTenant> tenant,

  /// The immediate parent organizational unit that this zone belongs to (such as under a tenant or sub-organization).
  required final pulumi.Input<GetZonesResultTenantUnit> tenantUnit,

  /// A full zone implies that DNS is hosted with Cloudflare. A partial zone is
  /// typically a partner-hosted zone or a CNAME setup.
  /// Available values: "full", "partial", "secondary", "internal".
  required final pulumi.Input<String> type,

  /// An array of domains used for custom name servers. This is only available for Business and Enterprise plans.
  required final pulumi.Input<List<String>> vanityNameServers,

  /// Verification key for partial zone setup.
  required final pulumi.Input<String> verificationKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'account':
          pulumi.Input.mapInputValue<
            GetZonesResultAccount,
            Map<String, dynamic>
          >(account, (value) => value.toMap()),
      'activatedOn': activatedOn,
      'cnameSuffix': cnameSuffix,
      'createdOn': createdOn,
      'developmentMode': developmentMode,
      'id': id,
      'meta':
          pulumi.Input.mapInputValue<GetZonesResultMeta, Map<String, dynamic>>(
            meta,
            (value) => value.toMap(),
          ),
      'modifiedOn': modifiedOn,
      'name': name,
      'nameServers': nameServers,
      'originalDnshost': originalDnshost,
      'originalNameServers': originalNameServers,
      'originalRegistrar': originalRegistrar,
      'owner':
          pulumi.Input.mapInputValue<GetZonesResultOwner, Map<String, dynamic>>(
            owner,
            (value) => value.toMap(),
          ),
      'paused': paused,
      'permissions': permissions,
      'plan':
          pulumi.Input.mapInputValue<GetZonesResultPlan, Map<String, dynamic>>(
            plan,
            (value) => value.toMap(),
          ),
      'status': status,
      'tenant':
          pulumi.Input.mapInputValue<
            GetZonesResultTenant,
            Map<String, dynamic>
          >(tenant, (value) => value.toMap()),
      'tenantUnit':
          pulumi.Input.mapInputValue<
            GetZonesResultTenantUnit,
            Map<String, dynamic>
          >(tenantUnit, (value) => value.toMap()),
      'type': type,
      'vanityNameServers': vanityNameServers,
      'verificationKey': verificationKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      account: pulumi.decodeObjectInput(
        map['account'],
        GetZonesResultAccount.fromMap,
      ),
      activatedOn: pulumi.decodeInput(map['activatedOn'], pulumi.decodeString),
      cnameSuffix: pulumi.decodeInput(map['cnameSuffix'], pulumi.decodeString),
      createdOn: pulumi.decodeInput(map['createdOn'], pulumi.decodeString),
      developmentMode: pulumi.decodeInput(
        map['developmentMode'],
        pulumi.decodeNumber,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      meta: pulumi.decodeObjectInput(map['meta'], GetZonesResultMeta.fromMap),
      modifiedOn: pulumi.decodeInput(map['modifiedOn'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      nameServers: pulumi.decodeInput(
        map['nameServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      originalDnshost: pulumi.decodeInput(
        map['originalDnshost'],
        pulumi.decodeString,
      ),
      originalNameServers: pulumi.decodeInput(
        map['originalNameServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      originalRegistrar: pulumi.decodeInput(
        map['originalRegistrar'],
        pulumi.decodeString,
      ),
      owner: pulumi.decodeObjectInput(
        map['owner'],
        GetZonesResultOwner.fromMap,
      ),
      paused: pulumi.decodeInput(map['paused'], pulumi.decodeBool),
      permissions: pulumi.decodeInput(
        map['permissions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      plan: pulumi.decodeObjectInput(map['plan'], GetZonesResultPlan.fromMap),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      tenant: pulumi.decodeObjectInput(
        map['tenant'],
        GetZonesResultTenant.fromMap,
      ),
      tenantUnit: pulumi.decodeObjectInput(
        map['tenantUnit'],
        GetZonesResultTenantUnit.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      vanityNameServers: pulumi.decodeInput(
        map['vanityNameServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      verificationKey: pulumi.decodeInput(
        map['verificationKey'],
        pulumi.decodeString,
      ),
    );
  }
}
