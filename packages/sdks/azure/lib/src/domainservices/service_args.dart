// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_initial_replica_set.dart';
import 'service_notifications.dart';
import 'service_secure_ldap.dart';
import 'service_security.dart';

/// {@template pulumi_domainservices_service_service_args_doc}
/// The set of arguments for Service.
/// {@endtemplate}
/// {@macro pulumi_domainservices_service_service_args_doc}
class const ServiceArgs({
  /// The configuration type of this Active Directory Domain. Possible values are `FullySynced` and `ResourceTrusting`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? domainConfigurationType,

  /// The Active Directory domain to use. See [official documentation](https://docs.microsoft.com/azure/active-directory-domain-services/tutorial-create-instance#create-a-managed-domain) for constraints and recommendations. Changing this forces a new resource to be created.
  required final pulumi.Input<String> domainName,

  /// Whether to enable group-based filtered sync (also called scoped synchronisation). Defaults to `false`.
  final pulumi.Input<bool?>? filteredSyncEnabled,

  /// An `initialReplicaSet` block as defined below. The initial replica set inherits the same location as the Domain Service resource.
  required final pulumi.Input<ServiceInitialReplicaSet> initialReplicaSet,

  /// The Azure location where the Domain Service exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The display name for your managed Active Directory Domain Service resource. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// A `notifications` block as defined below.
  final pulumi.Input<ServiceNotifications?>? notifications,

  /// The name of the Resource Group in which the Domain Service should exist. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A `secureLdap` block as defined below.
  final pulumi.Input<ServiceSecureLdap?>? secureLdap,

  /// A `security` block as defined below.
  final pulumi.Input<ServiceSecurity?>? security,

  /// The SKU to use when provisioning the Domain Service resource. One of `Standard`, `Enterprise` or `Premium`.
  required final pulumi.Input<String> sku,

  /// A mapping of tags assigned to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainConfigurationType': ?domainConfigurationType,
      'domainName': domainName,
      'filteredSyncEnabled': ?filteredSyncEnabled,
      'initialReplicaSet':
          pulumi.Input.mapInputValue<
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
      'resourceGroupName': resourceGroupName,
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
      'sku': sku,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainConfigurationType: pulumi.decodeOptionalInput(
        map['domainConfigurationType'],
        pulumi.decodeString,
      ),
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      filteredSyncEnabled: pulumi.decodeOptionalInput(
        map['filteredSyncEnabled'],
        pulumi.decodeBool,
      ),
      initialReplicaSet: pulumi.decodeObjectInput(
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
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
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
      sku: pulumi.decodeInput(map['sku'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
