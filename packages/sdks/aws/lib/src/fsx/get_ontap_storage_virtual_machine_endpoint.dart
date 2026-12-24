// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ontap_storage_virtual_machine_endpoint_iscsi.dart';
import 'get_ontap_storage_virtual_machine_endpoint_management.dart';
import 'get_ontap_storage_virtual_machine_endpoint_nf.dart';
import 'get_ontap_storage_virtual_machine_endpoint_smb.dart';

class const GetOntapStorageVirtualMachineEndpoint({
  /// Endpoint for connecting using the Internet Small Computer Systems Interface (iSCSI) protocol. See `iscsi` Block below.
  required final pulumi.Input<List<GetOntapStorageVirtualMachineEndpointIscsi>>
  iscsis,

  /// Endpoint for managing SVMs using the NetApp ONTAP CLI, NetApp ONTAP API, or NetApp CloudManager. See `management` Block below.
  required final pulumi.Input<
    List<GetOntapStorageVirtualMachineEndpointManagement>
  >
  managements,

  /// Endpoint for connecting using the Network File System (NFS) protocol. See `nfs` Block below.
  required final pulumi.Input<List<GetOntapStorageVirtualMachineEndpointNf>>
  nfs,

  /// Endpoint for connecting using the Server Message Block (SMB) protocol. See `smb` Block below.
  required final pulumi.Input<List<GetOntapStorageVirtualMachineEndpointSmb>>
  smbs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'iscsis':
          pulumi.Input.mapInputValue<
            List<GetOntapStorageVirtualMachineEndpointIscsi>,
            List<Map<String, dynamic>>
          >(
            iscsis,
            (value) =>
                pulumi.Input.encodeList<
                  GetOntapStorageVirtualMachineEndpointIscsi,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'managements':
          pulumi.Input.mapInputValue<
            List<GetOntapStorageVirtualMachineEndpointManagement>,
            List<Map<String, dynamic>>
          >(
            managements,
            (value) =>
                pulumi.Input.encodeList<
                  GetOntapStorageVirtualMachineEndpointManagement,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'nfs':
          pulumi.Input.mapInputValue<
            List<GetOntapStorageVirtualMachineEndpointNf>,
            List<Map<String, dynamic>>
          >(
            nfs,
            (value) =>
                pulumi.Input.encodeList<
                  GetOntapStorageVirtualMachineEndpointNf,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'smbs':
          pulumi.Input.mapInputValue<
            List<GetOntapStorageVirtualMachineEndpointSmb>,
            List<Map<String, dynamic>>
          >(
            smbs,
            (value) =>
                pulumi.Input.encodeList<
                  GetOntapStorageVirtualMachineEndpointSmb,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      iscsis: pulumi.decodeInput(
        map['iscsis'],
        (value) => pulumi.decodeObjectList(
          value,
          GetOntapStorageVirtualMachineEndpointIscsi.fromMap,
        ),
      ),
      managements: pulumi.decodeInput(
        map['managements'],
        (value) => pulumi.decodeObjectList(
          value,
          GetOntapStorageVirtualMachineEndpointManagement.fromMap,
        ),
      ),
      nfs: pulumi.decodeInput(
        map['nfs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetOntapStorageVirtualMachineEndpointNf.fromMap,
        ),
      ),
      smbs: pulumi.decodeInput(
        map['smbs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetOntapStorageVirtualMachineEndpointSmb.fromMap,
        ),
      ),
    );
  }
}
