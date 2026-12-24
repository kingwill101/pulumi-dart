import 'package:pulumi/pulumi.dart' as pulumi;

/// The ID of a supported feature. To add multiple values, use commas to separate values. Set to one or more of the following values: - VIRTIO_SCSI_MULTIQUEUE - WINDOWS - MULTI_IP_SUBNET - UEFI_COMPATIBLE - GVNIC - SEV_CAPABLE - SUSPEND_RESUME_COMPATIBLE - SEV_LIVE_MIGRATABLE - SEV_SNP_CAPABLE For more information, see Enabling guest operating system features.
enum GuestOsFeatureType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  bareMetalLinuxCompatible("BARE_METAL_LINUX_COMPATIBLE"),
  featureTypeUnspecified("FEATURE_TYPE_UNSPECIFIED"),
  gvnic("GVNIC"),
  idpf("IDPF"),
  multiIpSubnet("MULTI_IP_SUBNET"),
  secureBoot("SECURE_BOOT"),
  sevCapable("SEV_CAPABLE"),
  sevLiveMigratable("SEV_LIVE_MIGRATABLE"),
  sevLiveMigratableV2("SEV_LIVE_MIGRATABLE_V2"),
  sevSnpCapable("SEV_SNP_CAPABLE"),
  tdxCapable("TDX_CAPABLE"),
  uefiCompatible("UEFI_COMPATIBLE"),
  virtioScsiMultiqueue("VIRTIO_SCSI_MULTIQUEUE"),
  windows("WINDOWS");

  static GuestOsFeatureType fromValue(String value) => switch (value) {
    "BARE_METAL_LINUX_COMPATIBLE" => .bareMetalLinuxCompatible,
    "FEATURE_TYPE_UNSPECIFIED" => .featureTypeUnspecified,
    "GVNIC" => .gvnic,
    "IDPF" => .idpf,
    "MULTI_IP_SUBNET" => .multiIpSubnet,
    "SECURE_BOOT" => .secureBoot,
    "SEV_CAPABLE" => .sevCapable,
    "SEV_LIVE_MIGRATABLE" => .sevLiveMigratable,
    "SEV_LIVE_MIGRATABLE_V2" => .sevLiveMigratableV2,
    "SEV_SNP_CAPABLE" => .sevSnpCapable,
    "TDX_CAPABLE" => .tdxCapable,
    "UEFI_COMPATIBLE" => .uefiCompatible,
    "VIRTIO_SCSI_MULTIQUEUE" => .virtioScsiMultiqueue,
    "WINDOWS" => .windows,
    _ => throw ArgumentError('Unknown GuestOsFeatureType value: $value'),
  };
}
