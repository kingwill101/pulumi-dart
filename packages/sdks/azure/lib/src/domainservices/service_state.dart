// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_initial_replica_set.dart';
import 'service_notifications.dart';
import 'service_secure_ldap.dart';
import 'service_security.dart';

/// Input properties used for looking up and filtering Service resources.
class const ServiceState({
  /// A unique ID for the managed domain deployment.
  final pulumi.Input<String?>? deploymentId,

  /// The configuration type of this Active Directory Domain. Possible values are `FullySynced` and `ResourceTrusting`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? domainConfigurationType,

  /// The Active Directory domain to use. See [official documentation](https://docs.microsoft.com/azure/active-directory-domain-services/tutorial-create-instance#create-a-managed-domain) for constraints and recommendations. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? domainName,

  /// Whether to enable group-based filtered sync (also called scoped synchronisation). Defaults to `false`.
  final pulumi.Input<bool?>? filteredSyncEnabled,

  /// An `initialReplicaSet` block as defined below. The initial replica set inherits the same location as the Domain Service resource.
  final pulumi.Input<ServiceInitialReplicaSet?>? initialReplicaSet,

  /// The Azure location where the Domain Service exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The display name for your managed Active Directory Domain Service resource. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// A `notifications` block as defined below.
  final pulumi.Input<ServiceNotifications?>? notifications,

  /// The name of the Resource Group in which the Domain Service should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// The Azure resource ID for the domain service.
  final pulumi.Input<String?>? resourceId,

  /// A `secureLdap` block as defined below.
  final pulumi.Input<ServiceSecureLdap?>? secureLdap,

  /// A `security` block as defined below.
  final pulumi.Input<ServiceSecurity?>? security,

  /// The SKU to use when provisioning the Domain Service resource. One of `Standard`, `Enterprise` or `Premium`.
  final pulumi.Input<String?>? sku,
  final pulumi.Input<String?>? syncOwner,

  /// A mapping of tags assigned to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<String?>? tenantId,
  final pulumi.Input<int?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deploymentId': ?deploymentId,
      'domainConfigurationType': ?domainConfigurationType,
      'domainName': ?domainName,
      'filteredSyncEnabled': ?filteredSyncEnabled,
      'initialReplicaSet':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceInitialReplicaSet,
            Map<String, dynamic>
          >(initialReplicaSet, (value) => value.toMap()),
      'location': ?location,
      'name': ?name,
      'notifications':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceNotifications,
            Map<String, dynamic>
          >(notifications, (value) => value.toMap()),
      'resourceGroupName': ?resourceGroupName,
      'resourceId': ?resourceId,
      'secureLdap':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceSecureLdap,
            Map<String, dynamic>
          >(secureLdap, (value) => value.toMap()),
      'security':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceSecurity,
            Map<String, dynamic>
          >(security, (value) => value.toMap()),
      'sku': ?sku,
      'syncOwner': ?syncOwner,
      'tags': ?tags,
      'tenantId': ?tenantId,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deploymentId: pulumi.decodeOptionalInput(
        map['deploymentId'],
        pulumi.decodeString,
      ),
      domainConfigurationType: pulumi.decodeOptionalInput(
        map['domainConfigurationType'],
        pulumi.decodeString,
      ),
      domainName: pulumi.decodeOptionalInput(
        map['domainName'],
        pulumi.decodeString,
      ),
      filteredSyncEnabled: pulumi.decodeOptionalInput(
        map['filteredSyncEnabled'],
        pulumi.decodeBool,
      ),
      initialReplicaSet: pulumi.decodeOptionalObjectInput(
        map['initialReplicaSet'],
        ServiceInitialReplicaSet.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      notifications: pulumi.decodeOptionalObjectInput(
        map['notifications'],
        ServiceNotifications.fromMap,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
      secureLdap: pulumi.decodeOptionalObjectInput(
        map['secureLdap'],
        ServiceSecureLdap.fromMap,
      ),
      security: pulumi.decodeOptionalObjectInput(
        map['security'],
        ServiceSecurity.fromMap,
      ),
      sku: pulumi.decodeOptionalInput(map['sku'], pulumi.decodeString),
      syncOwner: pulumi.decodeOptionalInput(
        map['syncOwner'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeInt),
    );
  }
}
