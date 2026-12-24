// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'spoke_linked_router_appliance_instances_instance.dart';

class const SpokeLinkedRouterApplianceInstances({
  /// Dynamic routes overlapped/encompassed by exclude export ranges are excluded during export to hub.
  final pulumi.Input<List<String>?>? excludeExportRanges,

  /// Hub routes overlapped/encompassed by exclude import ranges are excluded during import from hub.
  final pulumi.Input<List<String>?>? excludeImportRanges,

  /// Dynamic routes fully encompassed by include export ranges are included during export to hub.
  final pulumi.Input<List<String>?>? includeExportRanges,

  /// Hub routes fully encompassed by include import ranges are included during import from hub.
  /// "ALL_IPV4_RANGES" or IPv4 CIDR ranges are allowed.
  final pulumi.Input<List<String>?>? includeImportRanges,

  /// The list of router appliance instances
  /// Structure is documented below.
  required final pulumi.Input<List<SpokeLinkedRouterApplianceInstancesInstance>>
  instances,

  /// A value that controls whether site-to-site data transfer is enabled for these resources. Note that data transfer is available only in supported locations.
  required final pulumi.Input<bool> siteToSiteDataTransfer,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludeExportRanges': ?excludeExportRanges,
      'excludeImportRanges': ?excludeImportRanges,
      'includeExportRanges': ?includeExportRanges,
      'includeImportRanges': ?includeImportRanges,
      'instances':
          pulumi.Input.mapInputValue<
            List<SpokeLinkedRouterApplianceInstancesInstance>,
            List<Map<String, dynamic>>
          >(
            instances,
            (value) =>
                pulumi.Input.encodeList<
                  SpokeLinkedRouterApplianceInstancesInstance,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'siteToSiteDataTransfer': siteToSiteDataTransfer,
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
      instances: pulumi.decodeInput(
        map['instances'],
        (value) => pulumi.decodeObjectList(
          value,
          SpokeLinkedRouterApplianceInstancesInstance.fromMap,
        ),
      ),
      siteToSiteDataTransfer: pulumi.decodeInput(
        map['siteToSiteDataTransfer'],
        pulumi.decodeBool,
      ),
    );
  }
}
