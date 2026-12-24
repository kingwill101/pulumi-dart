// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_assigned_service_identity.dart';
import 'test_base_account_sku.dart';

/// {@template pulumi_testbase_test_base_account_args_doc}
/// The set of arguments for TestBaseAccount.
/// {@endtemplate}
/// {@macro pulumi_testbase_test_base_account_args_doc}
class const TestBaseAccountArgs({
  /// The identity of the testBaseAccount.
  final pulumi.Input<SystemAssignedServiceIdentity?>? identity,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The flag indicating if we would like to restore the Test Base Accounts which were soft deleted before.
  final pulumi.Input<bool?>? restore,

  /// The SKU of the Test Base Account.
  required final pulumi.Input<TestBaseAccountSKU> sku,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The resource name of the Test Base Account.
  final pulumi.Input<String?>? testBaseAccountName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            SystemAssignedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'restore': ?restore,
      'sku':
          pulumi.Input.mapInputValue<TestBaseAccountSKU, Map<String, dynamic>>(
            sku,
            (value) => value.toMap(),
          ),
      'tags': ?tags,
      'testBaseAccountName': ?testBaseAccountName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        SystemAssignedServiceIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      restore: pulumi.decodeOptionalInput(map['restore'], pulumi.decodeBool),
      sku: pulumi.decodeObjectInput(map['sku'], TestBaseAccountSKU.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      testBaseAccountName: pulumi.decodeOptionalInput(
        map['testBaseAccountName'],
        pulumi.decodeString,
      ),
    );
  }
}
