// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ontap_storage_virtual_machine_endpoint_iscsi.dart';
import 'ontap_storage_virtual_machine_endpoint_management.dart';
import 'ontap_storage_virtual_machine_endpoint_nf.dart';
import 'ontap_storage_virtual_machine_endpoint_smb.dart';

class const OntapStorageVirtualMachineEndpoint({
  /// Endpoint for accessing data on your storage virtual machine via iSCSI protocol. See `endpoints.iscsi` below.
  final pulumi.Input<List<OntapStorageVirtualMachineEndpointIscsi>?>? iscsis,

  /// Endpoint for managing your file system using the NetApp ONTAP CLI and NetApp ONTAP API. See `endpoints.management` below.
  final pulumi.Input<List<OntapStorageVirtualMachineEndpointManagement>?>?
  managements,

  /// Endpoint for accessing data on your storage virtual machine via NFS protocol. See `endpoints.nfs` below.
  final pulumi.Input<List<OntapStorageVirtualMachineEndpointNf>?>? nfs,

  /// Endpoint for accessing data on your storage virtual machine via SMB protocol. This is only set if an activeDirectoryConfiguration has been set. See `endpoints.smb` below.
  final pulumi.Input<List<OntapStorageVirtualMachineEndpointSmb>?>? smbs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'iscsis':
          ?pulumi.Input.mapOptionalInputValue<
            List<OntapStorageVirtualMachineEndpointIscsi>,
            List<Map<String, dynamic>>
          >(
            iscsis,
            (value) =>
                pulumi.Input.encodeList<
                  OntapStorageVirtualMachineEndpointIscsi,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'managements':
          ?pulumi.Input.mapOptionalInputValue<
            List<OntapStorageVirtualMachineEndpointManagement>,
            List<Map<String, dynamic>>
          >(
            managements,
            (value) =>
                pulumi.Input.encodeList<
                  OntapStorageVirtualMachineEndpointManagement,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'nfs':
          ?pulumi.Input.mapOptionalInputValue<
            List<OntapStorageVirtualMachineEndpointNf>,
            List<Map<String, dynamic>>
          >(
            nfs,
            (value) =>
                pulumi.Input.encodeList<
                  OntapStorageVirtualMachineEndpointNf,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'smbs':
          ?pulumi.Input.mapOptionalInputValue<
            List<OntapStorageVirtualMachineEndpointSmb>,
            List<Map<String, dynamic>>
          >(
            smbs,
            (value) =>
                pulumi.Input.encodeList<
                  OntapStorageVirtualMachineEndpointSmb,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      iscsis: pulumi.decodeOptionalInput(
        map['iscsis'],
        (value) => pulumi.decodeObjectList(
          value,
          OntapStorageVirtualMachineEndpointIscsi.fromMap,
        ),
      ),
      managements: pulumi.decodeOptionalInput(
        map['managements'],
        (value) => pulumi.decodeObjectList(
          value,
          OntapStorageVirtualMachineEndpointManagement.fromMap,
        ),
      ),
      nfs: pulumi.decodeOptionalInput(
        map['nfs'],
        (value) => pulumi.decodeObjectList(
          value,
          OntapStorageVirtualMachineEndpointNf.fromMap,
        ),
      ),
      smbs: pulumi.decodeOptionalInput(
        map['smbs'],
        (value) => pulumi.decodeObjectList(
          value,
          OntapStorageVirtualMachineEndpointSmb.fromMap,
        ),
      ),
    );
  }
}
