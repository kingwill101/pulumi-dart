// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ontap_storage_virtual_machine_active_directory_configuration_self_managed_active_directory_configuration.dart';

class const OntapStorageVirtualMachineActiveDirectoryConfiguration({
  /// NetBIOS name of the Active Directory computer object that will be created for your SVM. This is often the same as the SVM name but can be different. AWS limits to 15 characters because of standard NetBIOS naming limits.
  final pulumi.Input<String?>? netbiosName,

  /// Configuration block that Amazon FSx uses to join the SVM to your self-managed (including on-premises) Microsoft Active Directory (AD) directory. Detailed below.
  final pulumi.Input<
    OntapStorageVirtualMachineActiveDirectoryConfigurationSelfManagedActiveDirectoryConfiguration?
  >?
  selfManagedActiveDirectoryConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'netbiosName': ?netbiosName,
      'selfManagedActiveDirectoryConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            OntapStorageVirtualMachineActiveDirectoryConfigurationSelfManagedActiveDirectoryConfiguration,
            Map<String, dynamic>
          >(selfManagedActiveDirectoryConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      netbiosName: pulumi.decodeOptionalInput(
        map['netbiosName'],
        pulumi.decodeString,
      ),
      selfManagedActiveDirectoryConfiguration: pulumi.decodeOptionalObjectInput(
        map['selfManagedActiveDirectoryConfiguration'],
        OntapStorageVirtualMachineActiveDirectoryConfigurationSelfManagedActiveDirectoryConfiguration
            .fromMap,
      ),
    );
  }
}
