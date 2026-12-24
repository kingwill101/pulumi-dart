// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RestoreWorkloadComputeInstanceRestorePropertiesNetworkInterfaceIpv6AccessConfig({
  /// (Optional)
  final pulumi.Input<String?>? externalIp,

  /// (Optional)
  final pulumi.Input<String?>? externalIpv6,

  /// (Optional)
  final pulumi.Input<int?>? externalIpv6PrefixLength,

  /// (Optional, Deprecated)
  /// The resource name of the backup instance.
  ///
  /// &gt; **Warning:** `name` is deprecated and will be removed in a future major release. The backup is identified by the parameters (location, backup_vault_id, data_source_id, backup_id).
  final pulumi.Input<String?>? name,

  /// Possible values: ["NETWORK_TIER_UNSPECIFIED", "PREMIUM", "STANDARD"]
  final pulumi.Input<String?>? networkTier,

  /// (Optional)
  final pulumi.Input<String?>? publicPtrDomainName,

  /// (Optional)
  final pulumi.Input<bool?>? setPublicPtr,

  /// Output only. Type of the resource.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'externalIp': ?externalIp,
      'externalIpv6': ?externalIpv6,
      'externalIpv6PrefixLength': ?externalIpv6PrefixLength,
      'name': ?name,
      'networkTier': ?networkTier,
      'publicPtrDomainName': ?publicPtrDomainName,
      'setPublicPtr': ?setPublicPtr,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      externalIp: pulumi.decodeOptionalInput(
        map['externalIp'],
        pulumi.decodeString,
      ),
      externalIpv6: pulumi.decodeOptionalInput(
        map['externalIpv6'],
        pulumi.decodeString,
      ),
      externalIpv6PrefixLength: pulumi.decodeOptionalInput(
        map['externalIpv6PrefixLength'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkTier: pulumi.decodeOptionalInput(
        map['networkTier'],
        pulumi.decodeString,
      ),
      publicPtrDomainName: pulumi.decodeOptionalInput(
        map['publicPtrDomainName'],
        pulumi.decodeString,
      ),
      setPublicPtr: pulumi.decodeOptionalInput(
        map['setPublicPtr'],
        pulumi.decodeBool,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
