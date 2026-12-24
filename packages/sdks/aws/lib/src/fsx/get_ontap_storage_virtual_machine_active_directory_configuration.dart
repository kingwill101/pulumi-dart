// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ontap_storage_virtual_machine_active_directory_configuration_self_managed_active_directory_configuration.dart';

class const GetOntapStorageVirtualMachineActiveDirectoryConfiguration({
  /// NetBIOS name of the AD computer object to which the SVM is joined.
  required final pulumi.Input<String> netbiosName,

  /// Configuration of the self-managed Microsoft Active Directory (AD) directory to which the SVM is joined. See `selfManagedActiveDirectoryConfiguration` Block below.
  required final pulumi.Input<
    List<
      GetOntapStorageVirtualMachineActiveDirectoryConfigurationSelfManagedActiveDirectoryConfiguration
    >
  >
  selfManagedActiveDirectoryConfigurations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'netbiosName': netbiosName,
      'selfManagedActiveDirectoryConfigurations':
          pulumi.Input.mapInputValue<
            List<
              GetOntapStorageVirtualMachineActiveDirectoryConfigurationSelfManagedActiveDirectoryConfiguration
            >,
            List<Map<String, dynamic>>
          >(
            selfManagedActiveDirectoryConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  GetOntapStorageVirtualMachineActiveDirectoryConfigurationSelfManagedActiveDirectoryConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      netbiosName: pulumi.decodeInput(map['netbiosName'], pulumi.decodeString),
      selfManagedActiveDirectoryConfigurations: pulumi.decodeInput(
        map['selfManagedActiveDirectoryConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetOntapStorageVirtualMachineActiveDirectoryConfigurationSelfManagedActiveDirectoryConfiguration
              .fromMap,
        ),
      ),
    );
  }
}
