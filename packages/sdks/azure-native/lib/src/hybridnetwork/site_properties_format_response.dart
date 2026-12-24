import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_arc_k8s_cluster_nfvidetails_response.dart';
import 'azure_core_nfvidetails_response.dart';
import 'azure_operator_nexus_cluster_nfvidetails_response.dart';
import 'referenced_resource_response.dart';

/// Site properties.
class const SitePropertiesFormatResponse({
  /// List of NFVIs
  final pulumi.Input<List<dynamic>?>? nfvis,

  /// The provisioning state of the site resource. **TODO**: Confirm if this is needed.
  required final pulumi.Input<String> provisioningState,

  /// The list of site network services on the site.
  required final pulumi.Input<List<ReferencedResourceResponse>>
  siteNetworkServiceReferences,
}) {
  /// Typed view of [nfvis].
  pulumi.Output<List<SitePropertiesFormatResponseNfvisUnion>?>?
  get nfvisValue =>
      nfvis?.toOutput().apply<List<SitePropertiesFormatResponseNfvisUnion>?>(
        (value) =>
            pulumi.decodeOptional<List<SitePropertiesFormatResponseNfvisUnion>>(
              value,
              (items) =>
                  pulumi.decodeList<SitePropertiesFormatResponseNfvisUnion>(
                    items,
                    SitePropertiesFormatResponseNfvisUnion.fromValue,
                  ),
            ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nfvis': ?nfvis,
      'provisioningState': provisioningState,
      'siteNetworkServiceReferences':
          pulumi.Input.mapInputValue<
            List<ReferencedResourceResponse>,
            List<Map<String, dynamic>>
          >(
            siteNetworkServiceReferences,
            (value) =>
                pulumi.Input.encodeList<
                  ReferencedResourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nfvis: pulumi.decodeOptionalInput(
        map['nfvis'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      siteNetworkServiceReferences: pulumi.decodeInput(
        map['siteNetworkServiceReferences'],
        (value) =>
            pulumi.decodeObjectList(value, ReferencedResourceResponse.fromMap),
      ),
    );
  }
}

/// Typed variants selected by the 'nfviType' wire property.
sealed class SitePropertiesFormatResponseNfvisUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SitePropertiesFormatResponseNfvisUnion item => item,
    AzureArcK8sClusterNFVIDetailsResponse item =>
      SitePropertiesFormatResponseNfvisUnionAsAzureArcK8sClusterNFVIDetailsResponse(
        item,
      ),
    AzureCoreNFVIDetailsResponse item =>
      SitePropertiesFormatResponseNfvisUnionAsAzureCoreNFVIDetailsResponse(
        item,
      ),
    AzureOperatorNexusClusterNFVIDetailsResponse item =>
      SitePropertiesFormatResponseNfvisUnionAsAzureOperatorNexusClusterNFVIDetailsResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      SitePropertiesFormatResponseNfvisUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid SitePropertiesFormatResponseNfvisUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['nfviType']) {
    'AzureArcKubernetes' =>
      SitePropertiesFormatResponseNfvisUnionAsAzureArcK8sClusterNFVIDetailsResponse(
        AzureArcK8sClusterNFVIDetailsResponse.fromMap(map),
      ),
    'AzureCore' =>
      SitePropertiesFormatResponseNfvisUnionAsAzureCoreNFVIDetailsResponse(
        AzureCoreNFVIDetailsResponse.fromMap(map),
      ),
    'AzureOperatorNexus' =>
      SitePropertiesFormatResponseNfvisUnionAsAzureOperatorNexusClusterNFVIDetailsResponse(
        AzureOperatorNexusClusterNFVIDetailsResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown SitePropertiesFormatResponseNfvisUnion discriminator',
    ),
  };
}

final class const SitePropertiesFormatResponseNfvisUnionAsAzureArcK8sClusterNFVIDetailsResponse(
  final AzureArcK8sClusterNFVIDetailsResponse value,
) extends SitePropertiesFormatResponseNfvisUnion {
  @override
  Map<String, dynamic> toMap() => {
    'nfviType': 'AzureArcKubernetes',
    ...value.toMap(),
  };
}

final class const SitePropertiesFormatResponseNfvisUnionAsAzureCoreNFVIDetailsResponse(
  final AzureCoreNFVIDetailsResponse value,
) extends SitePropertiesFormatResponseNfvisUnion {
  @override
  Map<String, dynamic> toMap() => {'nfviType': 'AzureCore', ...value.toMap()};
}

final class const SitePropertiesFormatResponseNfvisUnionAsAzureOperatorNexusClusterNFVIDetailsResponse(
  final AzureOperatorNexusClusterNFVIDetailsResponse value,
) extends SitePropertiesFormatResponseNfvisUnion {
  @override
  Map<String, dynamic> toMap() => {
    'nfviType': 'AzureOperatorNexus',
    ...value.toMap(),
  };
}
