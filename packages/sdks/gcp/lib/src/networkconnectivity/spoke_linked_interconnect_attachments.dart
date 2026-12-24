// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SpokeLinkedInterconnectAttachments({
  /// Dynamic routes overlapped/encompassed by exclude export ranges are excluded during export to hub.
  final pulumi.Input<List<String>?>? excludeExportRanges,

  /// Hub routes overlapped/encompassed by exclude import ranges are excluded during import from hub.
  final pulumi.Input<List<String>?>? excludeImportRanges,

  /// Dynamic routes fully encompassed by include export ranges are included during export to hub.
  final pulumi.Input<List<String>?>? includeExportRanges,

  /// Hub routes fully encompassed by include import ranges are included during import from hub.
  /// "ALL_IPV4_RANGES" or IPv4 CIDR ranges are allowed.
  final pulumi.Input<List<String>?>? includeImportRanges,

  /// A value that controls whether site-to-site data transfer is enabled for these resources. Note that data transfer is available only in supported locations.
  required final pulumi.Input<bool> siteToSiteDataTransfer,

  /// The URIs of linked interconnect attachment resources
  required final pulumi.Input<List<String>> uris,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludeExportRanges': ?excludeExportRanges,
      'excludeImportRanges': ?excludeImportRanges,
      'includeExportRanges': ?includeExportRanges,
      'includeImportRanges': ?includeImportRanges,
      'siteToSiteDataTransfer': siteToSiteDataTransfer,
      'uris': uris,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludeExportRanges: pulumi.decodeOptionalInput(
        map['excludeExportRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      excludeImportRanges: pulumi.decodeOptionalInput(
        map['excludeImportRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      includeExportRanges: pulumi.decodeOptionalInput(
        map['includeExportRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      includeImportRanges: pulumi.decodeOptionalInput(
        map['includeImportRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      siteToSiteDataTransfer: pulumi.decodeInput(
        map['siteToSiteDataTransfer'],
        pulumi.decodeBool,
      ),
      uris: pulumi.decodeInput(
        map['uris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
