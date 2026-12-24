// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// SSIS migration info with SSIS store type, overwrite policy.
class const SsisMigrationInfo({
  /// The overwrite option for the SSIS environment migration
  final pulumi.Input<dynamic>? environmentOverwriteOption,

  /// The overwrite option for the SSIS project migration
  final pulumi.Input<dynamic>? projectOverwriteOption,

  /// The SSIS store type of source, only SSIS catalog is supported now in DMS (classic)
  final pulumi.Input<dynamic>? ssisStoreType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environmentOverwriteOption': ?environmentOverwriteOption,
      'projectOverwriteOption': ?projectOverwriteOption,
      'ssisStoreType': ?ssisStoreType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      environmentOverwriteOption: pulumi.decodeOptionalInput(
        map['environmentOverwriteOption'],
        (value) => value,
      ),
      projectOverwriteOption: pulumi.decodeOptionalInput(
        map['projectOverwriteOption'],
        (value) => value,
      ),
      ssisStoreType: pulumi.decodeOptionalInput(
        map['ssisStoreType'],
        (value) => value,
      ),
    );
  }
}
