// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ontap_storage_virtual_machine_active_directory_configuration.dart';
import 'ontap_storage_virtual_machine_endpoint.dart';

/// Input properties used for looking up and filtering OntapStorageVirtualMachine resources.
class const OntapStorageVirtualMachineState({
  /// Configuration block that Amazon FSx uses to join the FSx ONTAP Storage Virtual Machine(SVM) to your Microsoft Active Directory (AD) directory. Detailed below.
  final pulumi.Input<OntapStorageVirtualMachineActiveDirectoryConfiguration?>?
  activeDirectoryConfiguration,

  /// ARN of the storage virtual machine.
  final pulumi.Input<String?>? arn,

  /// Endpoints that are used to access data or to manage the storage virtual machine using the NetApp ONTAP CLI, REST API, or NetApp SnapMirror. See `endpoints` below.
  final pulumi.Input<List<OntapStorageVirtualMachineEndpoint>?>? endpoints,

  /// ID of the Amazon FSx ONTAP File System that this SVM will be created on.
  final pulumi.Input<String?>? fileSystemId,

  /// Name of the SVM. You can use a maximum of 47 alphanumeric characters, plus the underscore (_) special character.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Root volume security style. Valid values are `UNIX`, `NTFS`, and `MIXED`. All volumes created under this SVM will inherit the root security style unless the security style is specified on the volume. Default value is `UNIX`.
  final pulumi.Input<String?>? rootVolumeSecurityStyle,

  /// SVM's subtype, e.g. `DEFAULT`
  final pulumi.Input<String?>? subtype,

  /// Password to use when logging on to the SVM using a secure shell (SSH) connection to the SVM's management endpoint. Doing so enables you to manage the SVM using the NetApp ONTAP CLI or REST API. If you do not specify a password, you can still use the file system's fsxadmin user to manage the SVM.
  final pulumi.Input<String?>? svmAdminPassword,

  /// Map of tags to assign to the storage virtual machine. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// SVM's UUID (universally unique identifier).
  final pulumi.Input<String?>? uuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeDirectoryConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            OntapStorageVirtualMachineActiveDirectoryConfiguration,
            Map<String, dynamic>
          >(activeDirectoryConfiguration, (value) => value.toMap()),
      'arn': ?arn,
      'endpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<OntapStorageVirtualMachineEndpoint>,
            List<Map<String, dynamic>>
          >(
            endpoints,
            (value) =>
                pulumi.Input.encodeList<
                  OntapStorageVirtualMachineEndpoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'fileSystemId': ?fileSystemId,
      'name': ?name,
      'region': ?region,
      'rootVolumeSecurityStyle': ?rootVolumeSecurityStyle,
      'subtype': ?subtype,
      'svmAdminPassword': ?svmAdminPassword,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'uuid': ?uuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeDirectoryConfiguration: pulumi.decodeOptionalObjectInput(
        map['activeDirectoryConfiguration'],
        OntapStorageVirtualMachineActiveDirectoryConfiguration.fromMap,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      endpoints: pulumi.decodeOptionalInput(
        map['endpoints'],
        (value) => pulumi.decodeObjectList(
          value,
          OntapStorageVirtualMachineEndpoint.fromMap,
        ),
      ),
      fileSystemId: pulumi.decodeOptionalInput(
        map['fileSystemId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      rootVolumeSecurityStyle: pulumi.decodeOptionalInput(
        map['rootVolumeSecurityStyle'],
        pulumi.decodeString,
      ),
      subtype: pulumi.decodeOptionalInput(map['subtype'], pulumi.decodeString),
      svmAdminPassword: pulumi.decodeOptionalInput(
        map['svmAdminPassword'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      uuid: pulumi.decodeOptionalInput(map['uuid'], pulumi.decodeString),
    );
  }
}
