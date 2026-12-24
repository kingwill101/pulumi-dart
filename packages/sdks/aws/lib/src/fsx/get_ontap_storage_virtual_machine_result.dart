// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ontap_storage_virtual_machine_active_directory_configuration.dart';
import 'get_ontap_storage_virtual_machine_endpoint.dart';
import 'get_ontap_storage_virtual_machine_filter.dart';
import 'get_ontap_storage_virtual_machine_lifecycle_transition_reason.dart';

/// Result data returned by getOntapStorageVirtualMachine.
class const GetOntapStorageVirtualMachineResult({
  /// Microsoft Active Directory configuration to which the SVM is joined, if applicable. See `activeDirectoryConfiguration` Block below.
  final List<GetOntapStorageVirtualMachineActiveDirectoryConfiguration>?
  activeDirectoryConfigurations,

  /// ARN of the SVM.
  final String? arn,

  /// Time that the SVM was created.
  final String? creationTime,

  /// Endpoints that are used to access data or to manage the SVM using the NetApp ONTAP CLI, REST API, or NetApp CloudManager. See `endpoints` Block below.
  final List<GetOntapStorageVirtualMachineEndpoint>? endpoints,

  /// Identifier of the file system (e.g. `fs-12345678`).
  final String? fileSystemId,
  final List<GetOntapStorageVirtualMachineFilter>? filters,
  final String? id,

  /// SVM's lifecycle status.
  final String? lifecycleStatus,

  /// Reason why the SVM lifecycle state changed. See `lifecycleTransitionReason` Block below.
  final List<GetOntapStorageVirtualMachineLifecycleTransitionReason>?
  lifecycleTransitionReasons,

  /// Name of the SVM, if provisioned.
  final String? name,
  final String? region,

  /// SVM's subtype.
  final String? subtype,

  /// Map of tags assigned to the resource.
  final Map<String, String>? tags,

  /// SVM's UUID.
  final String? uuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeDirectoryConfigurations': ?switch (activeDirectoryConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetOntapStorageVirtualMachineActiveDirectoryConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'arn': ?arn,
      'creationTime': ?creationTime,
      'endpoints': ?switch (endpoints) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetOntapStorageVirtualMachineEndpoint,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'fileSystemId': ?fileSystemId,
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetOntapStorageVirtualMachineFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'lifecycleStatus': ?lifecycleStatus,
      'lifecycleTransitionReasons': ?switch (lifecycleTransitionReasons) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetOntapStorageVirtualMachineLifecycleTransitionReason,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'region': ?region,
      'subtype': ?subtype,
      'tags': ?tags,
      'uuid': ?uuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeDirectoryConfigurations: pulumi.decodeOptional(
        map['activeDirectoryConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetOntapStorageVirtualMachineActiveDirectoryConfiguration.fromMap,
        ),
      ),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      creationTime: pulumi.decodeOptional(
        map['creationTime'],
        pulumi.decodeString,
      ),
      endpoints: pulumi.decodeOptional(
        map['endpoints'],
        (value) => pulumi.decodeObjectList(
          value,
          GetOntapStorageVirtualMachineEndpoint.fromMap,
        ),
      ),
      fileSystemId: pulumi.decodeOptional(
        map['fileSystemId'],
        pulumi.decodeString,
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetOntapStorageVirtualMachineFilter.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lifecycleStatus: pulumi.decodeOptional(
        map['lifecycleStatus'],
        pulumi.decodeString,
      ),
      lifecycleTransitionReasons: pulumi.decodeOptional(
        map['lifecycleTransitionReasons'],
        (value) => pulumi.decodeObjectList(
          value,
          GetOntapStorageVirtualMachineLifecycleTransitionReason.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      subtype: pulumi.decodeOptional(map['subtype'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      uuid: pulumi.decodeOptional(map['uuid'], pulumi.decodeString),
    );
  }
}
