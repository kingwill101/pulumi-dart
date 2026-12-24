import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_arc_k8s_cluster_nfvidetails.dart';
import 'azure_core_nfvidetails.dart';
import 'azure_operator_nexus_cluster_nfvidetails.dart';

/// Site properties.
class const SitePropertiesFormat({
  /// List of NFVIs
  final pulumi.Input<List<dynamic>?>? nfvis,
}) {
  /// Typed view of [nfvis].
  pulumi.Output<List<SitePropertiesFormatNfvisUnion>?>? get nfvisValue =>
      nfvis?.toOutput().apply<List<SitePropertiesFormatNfvisUnion>?>(
        (value) => pulumi.decodeOptional<List<SitePropertiesFormatNfvisUnion>>(
          value,
          (items) => pulumi.decodeList<SitePropertiesFormatNfvisUnion>(
            items,
            SitePropertiesFormatNfvisUnion.fromValue,
          ),
        ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'nfvis': ?nfvis};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nfvis: pulumi.decodeOptionalInput(
        map['nfvis'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
    );
  }
}

/// Typed variants selected by the 'nfviType' wire property.
sealed class SitePropertiesFormatNfvisUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SitePropertiesFormatNfvisUnion item => item,
    AzureArcK8sClusterNFVIDetails item =>
      SitePropertiesFormatNfvisUnionAsAzureArcK8sClusterNFVIDetails(item),
    AzureCoreNFVIDetails item =>
      SitePropertiesFormatNfvisUnionAsAzureCoreNFVIDetails(item),
    AzureOperatorNexusClusterNFVIDetails item =>
      SitePropertiesFormatNfvisUnionAsAzureOperatorNexusClusterNFVIDetails(
        item,
      ),
    Map map => pulumi.decodeObject(map, SitePropertiesFormatNfvisUnion.fromMap),
    _ => throw FormatException('Invalid SitePropertiesFormatNfvisUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['nfviType']) {
    'AzureArcKubernetes' =>
      SitePropertiesFormatNfvisUnionAsAzureArcK8sClusterNFVIDetails(
        AzureArcK8sClusterNFVIDetails.fromMap(map),
      ),
    'AzureCore' => SitePropertiesFormatNfvisUnionAsAzureCoreNFVIDetails(
      AzureCoreNFVIDetails.fromMap(map),
    ),
    'AzureOperatorNexus' =>
      SitePropertiesFormatNfvisUnionAsAzureOperatorNexusClusterNFVIDetails(
        AzureOperatorNexusClusterNFVIDetails.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown SitePropertiesFormatNfvisUnion discriminator',
    ),
  };
}

final class const SitePropertiesFormatNfvisUnionAsAzureArcK8sClusterNFVIDetails(
  final AzureArcK8sClusterNFVIDetails value,
) extends SitePropertiesFormatNfvisUnion {
  @override
  Map<String, dynamic> toMap() => {
    'nfviType': 'AzureArcKubernetes',
    ...value.toMap(),
  };
}

final class const SitePropertiesFormatNfvisUnionAsAzureCoreNFVIDetails(
  final AzureCoreNFVIDetails value,
) extends SitePropertiesFormatNfvisUnion {
  @override
  Map<String, dynamic> toMap() => {'nfviType': 'AzureCore', ...value.toMap()};
}

final class const SitePropertiesFormatNfvisUnionAsAzureOperatorNexusClusterNFVIDetails(
  final AzureOperatorNexusClusterNFVIDetails value,
) extends SitePropertiesFormatNfvisUnion {
  @override
  Map<String, dynamic> toMap() => {
    'nfviType': 'AzureOperatorNexus',
    ...value.toMap(),
  };
}
