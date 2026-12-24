// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'awselastic_block_store_volume_source_patch.dart';
import 'azure_disk_volume_source_patch.dart';
import 'azure_file_volume_source_patch.dart';
import 'ceph_fsvolume_source_patch.dart';
import 'cinder_volume_source_patch.dart';
import 'config_map_volume_source_patch.dart';
import 'csivolume_source_patch.dart';
import 'downward_apivolume_source_patch.dart';
import 'empty_dir_volume_source_patch.dart';
import 'ephemeral_volume_source_patch.dart';
import 'fcvolume_source_patch.dart';
import 'flex_volume_source_patch.dart';
import 'flocker_volume_source_patch.dart';
import 'gcepersistent_disk_volume_source_patch.dart';
import 'git_repo_volume_source_patch.dart';
import 'glusterfs_volume_source_patch.dart';
import 'host_path_volume_source_patch.dart';
import 'image_volume_source_patch.dart';
import 'iscsivolume_source_patch.dart';
import 'nfsvolume_source_patch.dart';
import 'persistent_volume_claim_volume_source_patch.dart';
import 'photon_persistent_disk_volume_source_patch.dart';
import 'portworx_volume_source_patch.dart';
import 'projected_volume_source_patch.dart';
import 'quobyte_volume_source_patch.dart';
import 'rbdvolume_source_patch.dart';
import 'scale_iovolume_source_patch.dart';
import 'secret_volume_source_patch.dart';
import 'storage_osvolume_source_patch.dart';
import 'vsphere_virtual_disk_volume_source_patch.dart';

/// Volume represents a named volume in a pod that may be accessed by any container in the pod.
class const VolumePatch({
  /// awsElasticBlockStore represents an AWS Disk resource that is attached to a kubelet's host machine and then exposed to the pod. Deprecated: AWSElasticBlockStore is deprecated. All operations for the in-tree awsElasticBlockStore type are redirected to the ebs.csi.aws.com CSI driver. More info: https://kubernetes.io/docs/concepts/storage/volumes#awselasticblockstore
  final pulumi.Input<AWSElasticBlockStoreVolumeSourcePatch?>?
  awsElasticBlockStore,

  /// azureDisk represents an Azure Data Disk mount on the host and bind mount to the pod. Deprecated: AzureDisk is deprecated. All operations for the in-tree azureDisk type are redirected to the disk.csi.azure.com CSI driver.
  final pulumi.Input<AzureDiskVolumeSourcePatch?>? azureDisk,

  /// azureFile represents an Azure File Service mount on the host and bind mount to the pod. Deprecated: AzureFile is deprecated. All operations for the in-tree azureFile type are redirected to the file.csi.azure.com CSI driver.
  final pulumi.Input<AzureFileVolumeSourcePatch?>? azureFile,

  /// cephFS represents a Ceph FS mount on the host that shares a pod's lifetime. Deprecated: CephFS is deprecated and the in-tree cephfs type is no longer supported.
  final pulumi.Input<CephFSVolumeSourcePatch?>? cephfs,

  /// cinder represents a cinder volume attached and mounted on kubelets host machine. Deprecated: Cinder is deprecated. All operations for the in-tree cinder type are redirected to the cinder.csi.openstack.org CSI driver. More info: https://examples.k8s.io/mysql-cinder-pd/README.md
  final pulumi.Input<CinderVolumeSourcePatch?>? cinder,

  /// configMap represents a configMap that should populate this volume
  final pulumi.Input<ConfigMapVolumeSourcePatch?>? configMap,

  /// csi (Container Storage Interface) represents ephemeral storage that is handled by certain external CSI drivers.
  final pulumi.Input<CSIVolumeSourcePatch?>? csi,

  /// downwardAPI represents downward API about the pod that should populate this volume
  final pulumi.Input<DownwardAPIVolumeSourcePatch?>? downwardAPI,

  /// emptyDir represents a temporary directory that shares a pod's lifetime. More info: https://kubernetes.io/docs/concepts/storage/volumes#emptydir
  final pulumi.Input<EmptyDirVolumeSourcePatch?>? emptyDir,

  /// ephemeral represents a volume that is handled by a cluster storage driver. The volume's lifecycle is tied to the pod that defines it - it will be created before the pod starts, and deleted when the pod is removed.
  ///
  /// Use this if: a) the volume is only needed while the pod runs, b) features of normal volumes like restoring from snapshot or capacity
  /// tracking are needed,
  /// c) the storage driver is specified through a storage class, and d) the storage driver supports dynamic volume provisioning through
  /// a PersistentVolumeClaim (see EphemeralVolumeSource for more
  /// information on the connection between this volume type
  /// and PersistentVolumeClaim).
  ///
  /// Use PersistentVolumeClaim or one of the vendor-specific APIs for volumes that persist for longer than the lifecycle of an individual pod.
  ///
  /// Use CSI for light-weight local ephemeral volumes if the CSI driver is meant to be used that way - see the documentation of the driver for more information.
  ///
  /// A pod can use both types of ephemeral volumes and persistent volumes at the same time.
  final pulumi.Input<EphemeralVolumeSourcePatch?>? ephemeral,

  /// fc represents a Fibre Channel resource that is attached to a kubelet's host machine and then exposed to the pod.
  final pulumi.Input<FCVolumeSourcePatch?>? fc,

  /// flexVolume represents a generic volume resource that is provisioned/attached using an exec based plugin. Deprecated: FlexVolume is deprecated. Consider using a CSIDriver instead.
  final pulumi.Input<FlexVolumeSourcePatch?>? flexVolume,

  /// flocker represents a Flocker volume attached to a kubelet's host machine. This depends on the Flocker control service being running. Deprecated: Flocker is deprecated and the in-tree flocker type is no longer supported.
  final pulumi.Input<FlockerVolumeSourcePatch?>? flocker,

  /// gcePersistentDisk represents a GCE Disk resource that is attached to a kubelet's host machine and then exposed to the pod. Deprecated: GCEPersistentDisk is deprecated. All operations for the in-tree gcePersistentDisk type are redirected to the pd.csi.storage.gke.io CSI driver. More info: https://kubernetes.io/docs/concepts/storage/volumes#gcepersistentdisk
  final pulumi.Input<GCEPersistentDiskVolumeSourcePatch?>? gcePersistentDisk,

  /// gitRepo represents a git repository at a particular revision. Deprecated: GitRepo is deprecated. To provision a container with a git repo, mount an EmptyDir into an InitContainer that clones the repo using git, then mount the EmptyDir into the Pod's container.
  final pulumi.Input<GitRepoVolumeSourcePatch?>? gitRepo,

  /// glusterfs represents a Glusterfs mount on the host that shares a pod's lifetime. Deprecated: Glusterfs is deprecated and the in-tree glusterfs type is no longer supported.
  final pulumi.Input<GlusterfsVolumeSourcePatch?>? glusterfs,

  /// hostPath represents a pre-existing file or directory on the host machine that is directly exposed to the container. This is generally used for system agents or other privileged things that are allowed to see the host machine. Most containers will NOT need this. More info: https://kubernetes.io/docs/concepts/storage/volumes#hostpath
  final pulumi.Input<HostPathVolumeSourcePatch?>? hostPath,

  /// image represents an OCI object (a container image or artifact) pulled and mounted on the kubelet's host machine. The volume is resolved at pod startup depending on which PullPolicy value is provided:
  ///
  /// - Always: the kubelet always attempts to pull the reference. Container creation will fail If the pull fails. - Never: the kubelet never pulls the reference and only uses a local image or artifact. Container creation will fail if the reference isn't present. - IfNotPresent: the kubelet pulls if the reference isn't already present on disk. Container creation will fail if the reference isn't present and the pull fails.
  ///
  /// The volume gets re-resolved if the pod gets deleted and recreated, which means that new remote content will become available on pod recreation. A failure to resolve or pull the image during pod startup will block containers from starting and may add significant latency. Failures will be retried using normal volume backoff and will be reported on the pod reason and message. The types of objects that may be mounted by this volume are defined by the container runtime implementation on a host machine and at minimum must include all valid types supported by the container image field. The OCI object gets mounted in a single directory (spec.containers[*].volumeMounts.mountPath) by merging the manifest layers in the same way as for container images. The volume will be mounted read-only (ro). Sub path mounts for containers are not supported (spec.containers[*].volumeMounts.subpath) before 1.33. The field spec.securityContext.fsGroupChangePolicy has no effect on this volume type.
  final pulumi.Input<ImageVolumeSourcePatch?>? image,

  /// iscsi represents an ISCSI Disk resource that is attached to a kubelet's host machine and then exposed to the pod. More info: https://kubernetes.io/docs/concepts/storage/volumes/#iscsi
  final pulumi.Input<ISCSIVolumeSourcePatch?>? iscsi,

  /// name of the volume. Must be a DNS_LABEL and unique within the pod. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names
  final pulumi.Input<String?>? name,

  /// nfs represents an NFS mount on the host that shares a pod's lifetime More info: https://kubernetes.io/docs/concepts/storage/volumes#nfs
  final pulumi.Input<NFSVolumeSourcePatch?>? nfs,

  /// persistentVolumeClaimVolumeSource represents a reference to a PersistentVolumeClaim in the same namespace. More info: https://kubernetes.io/docs/concepts/storage/persistent-volumes#persistentvolumeclaims
  final pulumi.Input<PersistentVolumeClaimVolumeSourcePatch?>?
  persistentVolumeClaim,

  /// photonPersistentDisk represents a PhotonController persistent disk attached and mounted on kubelets host machine. Deprecated: PhotonPersistentDisk is deprecated and the in-tree photonPersistentDisk type is no longer supported.
  final pulumi.Input<PhotonPersistentDiskVolumeSourcePatch?>?
  photonPersistentDisk,

  /// portworxVolume represents a portworx volume attached and mounted on kubelets host machine. Deprecated: PortworxVolume is deprecated. All operations for the in-tree portworxVolume type are redirected to the pxd.portworx.com CSI driver.
  final pulumi.Input<PortworxVolumeSourcePatch?>? portworxVolume,

  /// projected items for all in one resources secrets, configmaps, and downward API
  final pulumi.Input<ProjectedVolumeSourcePatch?>? projected,

  /// quobyte represents a Quobyte mount on the host that shares a pod's lifetime. Deprecated: Quobyte is deprecated and the in-tree quobyte type is no longer supported.
  final pulumi.Input<QuobyteVolumeSourcePatch?>? quobyte,

  /// rbd represents a Rados Block Device mount on the host that shares a pod's lifetime. Deprecated: RBD is deprecated and the in-tree rbd type is no longer supported.
  final pulumi.Input<RBDVolumeSourcePatch?>? rbd,

  /// scaleIO represents a ScaleIO persistent volume attached and mounted on Kubernetes nodes. Deprecated: ScaleIO is deprecated and the in-tree scaleIO type is no longer supported.
  final pulumi.Input<ScaleIOVolumeSourcePatch?>? scaleIO,

  /// secret represents a secret that should populate this volume. More info: https://kubernetes.io/docs/concepts/storage/volumes#secret
  final pulumi.Input<SecretVolumeSourcePatch?>? secret,

  /// storageOS represents a StorageOS volume attached and mounted on Kubernetes nodes. Deprecated: StorageOS is deprecated and the in-tree storageos type is no longer supported.
  final pulumi.Input<StorageOSVolumeSourcePatch?>? storageos,

  /// vsphereVolume represents a vSphere volume attached and mounted on kubelets host machine. Deprecated: VsphereVolume is deprecated. All operations for the in-tree vsphereVolume type are redirected to the csi.vsphere.vmware.com CSI driver.
  final pulumi.Input<VsphereVirtualDiskVolumeSourcePatch?>? vsphereVolume,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsElasticBlockStore':
          ?pulumi.Input.mapOptionalInputValue<
            AWSElasticBlockStoreVolumeSourcePatch,
            Map<String, dynamic>
          >(awsElasticBlockStore, (value) => value.toMap()),
      'azureDisk':
          ?pulumi.Input.mapOptionalInputValue<
            AzureDiskVolumeSourcePatch,
            Map<String, dynamic>
          >(azureDisk, (value) => value.toMap()),
      'azureFile':
          ?pulumi.Input.mapOptionalInputValue<
            AzureFileVolumeSourcePatch,
            Map<String, dynamic>
          >(azureFile, (value) => value.toMap()),
      'cephfs':
          ?pulumi.Input.mapOptionalInputValue<
            CephFSVolumeSourcePatch,
            Map<String, dynamic>
          >(cephfs, (value) => value.toMap()),
      'cinder':
          ?pulumi.Input.mapOptionalInputValue<
            CinderVolumeSourcePatch,
            Map<String, dynamic>
          >(cinder, (value) => value.toMap()),
      'configMap':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigMapVolumeSourcePatch,
            Map<String, dynamic>
          >(configMap, (value) => value.toMap()),
      'csi':
          ?pulumi.Input.mapOptionalInputValue<
            CSIVolumeSourcePatch,
            Map<String, dynamic>
          >(csi, (value) => value.toMap()),
      'downwardAPI':
          ?pulumi.Input.mapOptionalInputValue<
            DownwardAPIVolumeSourcePatch,
            Map<String, dynamic>
          >(downwardAPI, (value) => value.toMap()),
      'emptyDir':
          ?pulumi.Input.mapOptionalInputValue<
            EmptyDirVolumeSourcePatch,
            Map<String, dynamic>
          >(emptyDir, (value) => value.toMap()),
      'ephemeral':
          ?pulumi.Input.mapOptionalInputValue<
            EphemeralVolumeSourcePatch,
            Map<String, dynamic>
          >(ephemeral, (value) => value.toMap()),
      'fc':
          ?pulumi.Input.mapOptionalInputValue<
            FCVolumeSourcePatch,
            Map<String, dynamic>
          >(fc, (value) => value.toMap()),
      'flexVolume':
          ?pulumi.Input.mapOptionalInputValue<
            FlexVolumeSourcePatch,
            Map<String, dynamic>
          >(flexVolume, (value) => value.toMap()),
      'flocker':
          ?pulumi.Input.mapOptionalInputValue<
            FlockerVolumeSourcePatch,
            Map<String, dynamic>
          >(flocker, (value) => value.toMap()),
      'gcePersistentDisk':
          ?pulumi.Input.mapOptionalInputValue<
            GCEPersistentDiskVolumeSourcePatch,
            Map<String, dynamic>
          >(gcePersistentDisk, (value) => value.toMap()),
      'gitRepo':
          ?pulumi.Input.mapOptionalInputValue<
            GitRepoVolumeSourcePatch,
            Map<String, dynamic>
          >(gitRepo, (value) => value.toMap()),
      'glusterfs':
          ?pulumi.Input.mapOptionalInputValue<
            GlusterfsVolumeSourcePatch,
            Map<String, dynamic>
          >(glusterfs, (value) => value.toMap()),
      'hostPath':
          ?pulumi.Input.mapOptionalInputValue<
            HostPathVolumeSourcePatch,
            Map<String, dynamic>
          >(hostPath, (value) => value.toMap()),
      'image':
          ?pulumi.Input.mapOptionalInputValue<
            ImageVolumeSourcePatch,
            Map<String, dynamic>
          >(image, (value) => value.toMap()),
      'iscsi':
          ?pulumi.Input.mapOptionalInputValue<
            ISCSIVolumeSourcePatch,
            Map<String, dynamic>
          >(iscsi, (value) => value.toMap()),
      'name': ?name,
      'nfs':
          ?pulumi.Input.mapOptionalInputValue<
            NFSVolumeSourcePatch,
            Map<String, dynamic>
          >(nfs, (value) => value.toMap()),
      'persistentVolumeClaim':
          ?pulumi.Input.mapOptionalInputValue<
            PersistentVolumeClaimVolumeSourcePatch,
            Map<String, dynamic>
          >(persistentVolumeClaim, (value) => value.toMap()),
      'photonPersistentDisk':
          ?pulumi.Input.mapOptionalInputValue<
            PhotonPersistentDiskVolumeSourcePatch,
            Map<String, dynamic>
          >(photonPersistentDisk, (value) => value.toMap()),
      'portworxVolume':
          ?pulumi.Input.mapOptionalInputValue<
            PortworxVolumeSourcePatch,
            Map<String, dynamic>
          >(portworxVolume, (value) => value.toMap()),
      'projected':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectedVolumeSourcePatch,
            Map<String, dynamic>
          >(projected, (value) => value.toMap()),
      'quobyte':
          ?pulumi.Input.mapOptionalInputValue<
            QuobyteVolumeSourcePatch,
            Map<String, dynamic>
          >(quobyte, (value) => value.toMap()),
      'rbd':
          ?pulumi.Input.mapOptionalInputValue<
            RBDVolumeSourcePatch,
            Map<String, dynamic>
          >(rbd, (value) => value.toMap()),
      'scaleIO':
          ?pulumi.Input.mapOptionalInputValue<
            ScaleIOVolumeSourcePatch,
            Map<String, dynamic>
          >(scaleIO, (value) => value.toMap()),
      'secret':
          ?pulumi.Input.mapOptionalInputValue<
            SecretVolumeSourcePatch,
            Map<String, dynamic>
          >(secret, (value) => value.toMap()),
      'storageos':
          ?pulumi.Input.mapOptionalInputValue<
            StorageOSVolumeSourcePatch,
            Map<String, dynamic>
          >(storageos, (value) => value.toMap()),
      'vsphereVolume':
          ?pulumi.Input.mapOptionalInputValue<
            VsphereVirtualDiskVolumeSourcePatch,
            Map<String, dynamic>
          >(vsphereVolume, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsElasticBlockStore: pulumi.decodeOptionalObjectInput(
        map['awsElasticBlockStore'],
        AWSElasticBlockStoreVolumeSourcePatch.fromMap,
      ),
      azureDisk: pulumi.decodeOptionalObjectInput(
        map['azureDisk'],
        AzureDiskVolumeSourcePatch.fromMap,
      ),
      azureFile: pulumi.decodeOptionalObjectInput(
        map['azureFile'],
        AzureFileVolumeSourcePatch.fromMap,
      ),
      cephfs: pulumi.decodeOptionalObjectInput(
        map['cephfs'],
        CephFSVolumeSourcePatch.fromMap,
      ),
      cinder: pulumi.decodeOptionalObjectInput(
        map['cinder'],
        CinderVolumeSourcePatch.fromMap,
      ),
      configMap: pulumi.decodeOptionalObjectInput(
        map['configMap'],
        ConfigMapVolumeSourcePatch.fromMap,
      ),
      csi: pulumi.decodeOptionalObjectInput(
        map['csi'],
        CSIVolumeSourcePatch.fromMap,
      ),
      downwardAPI: pulumi.decodeOptionalObjectInput(
        map['downwardAPI'],
        DownwardAPIVolumeSourcePatch.fromMap,
      ),
      emptyDir: pulumi.decodeOptionalObjectInput(
        map['emptyDir'],
        EmptyDirVolumeSourcePatch.fromMap,
      ),
      ephemeral: pulumi.decodeOptionalObjectInput(
        map['ephemeral'],
        EphemeralVolumeSourcePatch.fromMap,
      ),
      fc: pulumi.decodeOptionalObjectInput(
        map['fc'],
        FCVolumeSourcePatch.fromMap,
      ),
      flexVolume: pulumi.decodeOptionalObjectInput(
        map['flexVolume'],
        FlexVolumeSourcePatch.fromMap,
      ),
      flocker: pulumi.decodeOptionalObjectInput(
        map['flocker'],
        FlockerVolumeSourcePatch.fromMap,
      ),
      gcePersistentDisk: pulumi.decodeOptionalObjectInput(
        map['gcePersistentDisk'],
        GCEPersistentDiskVolumeSourcePatch.fromMap,
      ),
      gitRepo: pulumi.decodeOptionalObjectInput(
        map['gitRepo'],
        GitRepoVolumeSourcePatch.fromMap,
      ),
      glusterfs: pulumi.decodeOptionalObjectInput(
        map['glusterfs'],
        GlusterfsVolumeSourcePatch.fromMap,
      ),
      hostPath: pulumi.decodeOptionalObjectInput(
        map['hostPath'],
        HostPathVolumeSourcePatch.fromMap,
      ),
      image: pulumi.decodeOptionalObjectInput(
        map['image'],
        ImageVolumeSourcePatch.fromMap,
      ),
      iscsi: pulumi.decodeOptionalObjectInput(
        map['iscsi'],
        ISCSIVolumeSourcePatch.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nfs: pulumi.decodeOptionalObjectInput(
        map['nfs'],
        NFSVolumeSourcePatch.fromMap,
      ),
      persistentVolumeClaim: pulumi.decodeOptionalObjectInput(
        map['persistentVolumeClaim'],
        PersistentVolumeClaimVolumeSourcePatch.fromMap,
      ),
      photonPersistentDisk: pulumi.decodeOptionalObjectInput(
        map['photonPersistentDisk'],
        PhotonPersistentDiskVolumeSourcePatch.fromMap,
      ),
      portworxVolume: pulumi.decodeOptionalObjectInput(
        map['portworxVolume'],
        PortworxVolumeSourcePatch.fromMap,
      ),
      projected: pulumi.decodeOptionalObjectInput(
        map['projected'],
        ProjectedVolumeSourcePatch.fromMap,
      ),
      quobyte: pulumi.decodeOptionalObjectInput(
        map['quobyte'],
        QuobyteVolumeSourcePatch.fromMap,
      ),
      rbd: pulumi.decodeOptionalObjectInput(
        map['rbd'],
        RBDVolumeSourcePatch.fromMap,
      ),
      scaleIO: pulumi.decodeOptionalObjectInput(
        map['scaleIO'],
        ScaleIOVolumeSourcePatch.fromMap,
      ),
      secret: pulumi.decodeOptionalObjectInput(
        map['secret'],
        SecretVolumeSourcePatch.fromMap,
      ),
      storageos: pulumi.decodeOptionalObjectInput(
        map['storageos'],
        StorageOSVolumeSourcePatch.fromMap,
      ),
      vsphereVolume: pulumi.decodeOptionalObjectInput(
        map['vsphereVolume'],
        VsphereVirtualDiskVolumeSourcePatch.fromMap,
      ),
    );
  }
}
