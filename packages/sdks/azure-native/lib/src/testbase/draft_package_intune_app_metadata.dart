// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'draft_package_intune_app_metadata_item.dart';

/// The metadata of Intune app(s) used for generation.
class const DraftPackageIntuneAppMetadata({
  /// The Metadata of the Intune App through intunewin file uploading.
  final pulumi.Input<DraftPackageIntuneAppMetadataItem?>? intuneApp,

  /// The Metadata of dependencies of the Intune App through intunewin file uploading.
  final pulumi.Input<List<DraftPackageIntuneAppMetadataItem>?>?
  intuneAppDependencies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'intuneApp':
          ?pulumi.Input.mapOptionalInputValue<
            DraftPackageIntuneAppMetadataItem,
            Map<String, dynamic>
          >(intuneApp, (value) => value.toMap()),
      'intuneAppDependencies':
          ?pulumi.Input.mapOptionalInputValue<
            List<DraftPackageIntuneAppMetadataItem>,
            List<Map<String, dynamic>>
          >(
            intuneAppDependencies,
            (value) =>
                pulumi.Input.encodeList<
                  DraftPackageIntuneAppMetadataItem,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      intuneApp: pulumi.decodeOptionalObjectInput(
        map['intuneApp'],
        DraftPackageIntuneAppMetadataItem.fromMap,
      ),
      intuneAppDependencies: pulumi.decodeOptionalInput(
        map['intuneAppDependencies'],
        (value) => pulumi.decodeObjectList(
          value,
          DraftPackageIntuneAppMetadataItem.fromMap,
        ),
      ),
    );
  }
}
