import 'package:pulumi/pulumi.dart' as pulumi;

import 'a2_apolicy_details_response.dart';
import 'hyper_vreplica_azure_policy_details_response.dart';
import 'hyper_vreplica_base_policy_details_response.dart';
import 'hyper_vreplica_blue_policy_details_response.dart';
import 'hyper_vreplica_policy_details_response.dart';
import 'in_mage_azure_v2_policy_details_response.dart';
import 'in_mage_base_policy_details_response.dart';
import 'in_mage_policy_details_response.dart';
import 'in_mage_rcm_failback_policy_details_response.dart';
import 'in_mage_rcm_policy_details_response.dart';
import 'vmware_cbt_policy_details_response.dart';

/// Protection profile custom data details.
class const PolicyPropertiesResponse({
  /// The FriendlyName.
  final pulumi.Input<String?>? friendlyName,

  /// The ReplicationChannelSetting.
  final pulumi.Input<dynamic>? providerSpecificDetails,
}) {
  /// Typed view of [providerSpecificDetails].
  pulumi.Output<PolicyPropertiesResponseProviderSpecificDetailsUnion?>?
  get providerSpecificDetailsValue => switch (providerSpecificDetails) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        PolicyPropertiesResponseProviderSpecificDetailsUnion?
      >(
        input,
        (value) => value == null
            ? null
            : PolicyPropertiesResponseProviderSpecificDetailsUnion.fromValue(
                value,
              ),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'friendlyName': ?friendlyName,
      'providerSpecificDetails': ?providerSpecificDetails,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      friendlyName: pulumi.decodeOptionalInput(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      providerSpecificDetails: pulumi.decodeOptionalInput(
        map['providerSpecificDetails'],
        (value) => value,
      ),
    );
  }
}

/// Typed variants selected by the 'instanceType' wire property.
sealed class PolicyPropertiesResponseProviderSpecificDetailsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    PolicyPropertiesResponseProviderSpecificDetailsUnion item => item,
    A2APolicyDetailsResponse item =>
      PolicyPropertiesResponseProviderSpecificDetailsUnionAsA2APolicyDetailsResponse(
        item,
      ),
    HyperVReplicaPolicyDetailsResponse item =>
      PolicyPropertiesResponseProviderSpecificDetailsUnionAsHyperVReplicaPolicyDetailsResponse(
        item,
      ),
    HyperVReplicaBluePolicyDetailsResponse item =>
      PolicyPropertiesResponseProviderSpecificDetailsUnionAsHyperVReplicaBluePolicyDetailsResponse(
        item,
      ),
    HyperVReplicaAzurePolicyDetailsResponse item =>
      PolicyPropertiesResponseProviderSpecificDetailsUnionAsHyperVReplicaAzurePolicyDetailsResponse(
        item,
      ),
    HyperVReplicaBasePolicyDetailsResponse item =>
      PolicyPropertiesResponseProviderSpecificDetailsUnionAsHyperVReplicaBasePolicyDetailsResponse(
        item,
      ),
    InMagePolicyDetailsResponse item =>
      PolicyPropertiesResponseProviderSpecificDetailsUnionAsInMagePolicyDetailsResponse(
        item,
      ),
    InMageAzureV2PolicyDetailsResponse item =>
      PolicyPropertiesResponseProviderSpecificDetailsUnionAsInMageAzureV2PolicyDetailsResponse(
        item,
      ),
    InMageBasePolicyDetailsResponse item =>
      PolicyPropertiesResponseProviderSpecificDetailsUnionAsInMageBasePolicyDetailsResponse(
        item,
      ),
    InMageRcmPolicyDetailsResponse item =>
      PolicyPropertiesResponseProviderSpecificDetailsUnionAsInMageRcmPolicyDetailsResponse(
        item,
      ),
    InMageRcmFailbackPolicyDetailsResponse item =>
      PolicyPropertiesResponseProviderSpecificDetailsUnionAsInMageRcmFailbackPolicyDetailsResponse(
        item,
      ),
    VmwareCbtPolicyDetailsResponse item =>
      PolicyPropertiesResponseProviderSpecificDetailsUnionAsVmwareCbtPolicyDetailsResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      PolicyPropertiesResponseProviderSpecificDetailsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid PolicyPropertiesResponseProviderSpecificDetailsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['instanceType']) {
    'A2A' =>
      PolicyPropertiesResponseProviderSpecificDetailsUnionAsA2APolicyDetailsResponse(
        A2APolicyDetailsResponse.fromMap(map),
      ),
    'HyperVReplica2012' =>
      PolicyPropertiesResponseProviderSpecificDetailsUnionAsHyperVReplicaPolicyDetailsResponse(
        HyperVReplicaPolicyDetailsResponse.fromMap(map),
      ),
    'HyperVReplica2012R2' =>
      PolicyPropertiesResponseProviderSpecificDetailsUnionAsHyperVReplicaBluePolicyDetailsResponse(
        HyperVReplicaBluePolicyDetailsResponse.fromMap(map),
      ),
    'HyperVReplicaAzure' =>
      PolicyPropertiesResponseProviderSpecificDetailsUnionAsHyperVReplicaAzurePolicyDetailsResponse(
        HyperVReplicaAzurePolicyDetailsResponse.fromMap(map),
      ),
    'HyperVReplicaBasePolicyDetails' =>
      PolicyPropertiesResponseProviderSpecificDetailsUnionAsHyperVReplicaBasePolicyDetailsResponse(
        HyperVReplicaBasePolicyDetailsResponse.fromMap(map),
      ),
    'InMage' =>
      PolicyPropertiesResponseProviderSpecificDetailsUnionAsInMagePolicyDetailsResponse(
        InMagePolicyDetailsResponse.fromMap(map),
      ),
    'InMageAzureV2' =>
      PolicyPropertiesResponseProviderSpecificDetailsUnionAsInMageAzureV2PolicyDetailsResponse(
        InMageAzureV2PolicyDetailsResponse.fromMap(map),
      ),
    'InMageBasePolicyDetails' =>
      PolicyPropertiesResponseProviderSpecificDetailsUnionAsInMageBasePolicyDetailsResponse(
        InMageBasePolicyDetailsResponse.fromMap(map),
      ),
    'InMageRcm' =>
      PolicyPropertiesResponseProviderSpecificDetailsUnionAsInMageRcmPolicyDetailsResponse(
        InMageRcmPolicyDetailsResponse.fromMap(map),
      ),
    'InMageRcmFailback' =>
      PolicyPropertiesResponseProviderSpecificDetailsUnionAsInMageRcmFailbackPolicyDetailsResponse(
        InMageRcmFailbackPolicyDetailsResponse.fromMap(map),
      ),
    'VMwareCbt' =>
      PolicyPropertiesResponseProviderSpecificDetailsUnionAsVmwareCbtPolicyDetailsResponse(
        VmwareCbtPolicyDetailsResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown PolicyPropertiesResponseProviderSpecificDetailsUnion discriminator',
    ),
  };
}

final class const PolicyPropertiesResponseProviderSpecificDetailsUnionAsA2APolicyDetailsResponse(
  final A2APolicyDetailsResponse value,
) extends PolicyPropertiesResponseProviderSpecificDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {'instanceType': 'A2A', ...value.toMap()};
}

final class const PolicyPropertiesResponseProviderSpecificDetailsUnionAsHyperVReplicaPolicyDetailsResponse(
  final HyperVReplicaPolicyDetailsResponse value,
) extends PolicyPropertiesResponseProviderSpecificDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'HyperVReplica2012',
    ...value.toMap(),
  };
}

final class const PolicyPropertiesResponseProviderSpecificDetailsUnionAsHyperVReplicaBluePolicyDetailsResponse(
  final HyperVReplicaBluePolicyDetailsResponse value,
) extends PolicyPropertiesResponseProviderSpecificDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'HyperVReplica2012R2',
    ...value.toMap(),
  };
}

final class const PolicyPropertiesResponseProviderSpecificDetailsUnionAsHyperVReplicaAzurePolicyDetailsResponse(
  final HyperVReplicaAzurePolicyDetailsResponse value,
) extends PolicyPropertiesResponseProviderSpecificDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'HyperVReplicaAzure',
    ...value.toMap(),
  };
}

final class const PolicyPropertiesResponseProviderSpecificDetailsUnionAsHyperVReplicaBasePolicyDetailsResponse(
  final HyperVReplicaBasePolicyDetailsResponse value,
) extends PolicyPropertiesResponseProviderSpecificDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'HyperVReplicaBasePolicyDetails',
    ...value.toMap(),
  };
}

final class const PolicyPropertiesResponseProviderSpecificDetailsUnionAsInMagePolicyDetailsResponse(
  final InMagePolicyDetailsResponse value,
) extends PolicyPropertiesResponseProviderSpecificDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {'instanceType': 'InMage', ...value.toMap()};
}

final class const PolicyPropertiesResponseProviderSpecificDetailsUnionAsInMageAzureV2PolicyDetailsResponse(
  final InMageAzureV2PolicyDetailsResponse value,
) extends PolicyPropertiesResponseProviderSpecificDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'InMageAzureV2',
    ...value.toMap(),
  };
}

final class const PolicyPropertiesResponseProviderSpecificDetailsUnionAsInMageBasePolicyDetailsResponse(
  final InMageBasePolicyDetailsResponse value,
) extends PolicyPropertiesResponseProviderSpecificDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'InMageBasePolicyDetails',
    ...value.toMap(),
  };
}

final class const PolicyPropertiesResponseProviderSpecificDetailsUnionAsInMageRcmPolicyDetailsResponse(
  final InMageRcmPolicyDetailsResponse value,
) extends PolicyPropertiesResponseProviderSpecificDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'InMageRcm',
    ...value.toMap(),
  };
}

final class const PolicyPropertiesResponseProviderSpecificDetailsUnionAsInMageRcmFailbackPolicyDetailsResponse(
  final InMageRcmFailbackPolicyDetailsResponse value,
) extends PolicyPropertiesResponseProviderSpecificDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'InMageRcmFailback',
    ...value.toMap(),
  };
}

final class const PolicyPropertiesResponseProviderSpecificDetailsUnionAsVmwareCbtPolicyDetailsResponse(
  final VmwareCbtPolicyDetailsResponse value,
) extends PolicyPropertiesResponseProviderSpecificDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'VMwareCbt',
    ...value.toMap(),
  };
}
