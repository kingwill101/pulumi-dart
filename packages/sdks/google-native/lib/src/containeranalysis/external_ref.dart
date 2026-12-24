// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'external_ref_category.dart';

/// An External Reference allows a Package to reference an external source of additional information, metadata, enumerations, asset identifiers, or downloadable content believed to be relevant to the Package
class const ExternalRef({
  /// An External Reference allows a Package to reference an external source of additional information, metadata, enumerations, asset identifiers, or downloadable content believed to be relevant to the Package
  final pulumi.Input<ExternalRefCategory?>? category,

  /// Human-readable information about the purpose and target of the reference
  final pulumi.Input<String?>? comment,

  /// The unique string with no spaces necessary to access the package-specific information, metadata, or content within the target location
  final pulumi.Input<String?>? locator,

  /// Type of category (e.g. 'npm' for the PACKAGE_MANAGER category)
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'category':
          ?pulumi.Input.mapOptionalInputValue<ExternalRefCategory, String>(
            category,
            (value) => value.wireValue,
          ),
      'comment': ?comment,
      'locator': ?locator,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      category: pulumi.decodeEnumOptionalInput(
        map['category'],
        ExternalRefCategory.fromValue,
      ),
      comment: pulumi.decodeOptionalInput(map['comment'], pulumi.decodeString),
      locator: pulumi.decodeOptionalInput(map['locator'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
