// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An External Reference allows a Package to reference an external source of additional information, metadata, enumerations, asset identifiers, or downloadable content believed to be relevant to the Package
class const ExternalRefResponseContaineranalysisV1beta1({
  /// An External Reference allows a Package to reference an external source of additional information, metadata, enumerations, asset identifiers, or downloadable content believed to be relevant to the Package
  required final pulumi.Input<String> category,

  /// Human-readable information about the purpose and target of the reference
  required final pulumi.Input<String> comment,

  /// The unique string with no spaces necessary to access the package-specific information, metadata, or content within the target location
  required final pulumi.Input<String> locator,

  /// Type of category (e.g. 'npm' for the PACKAGE_MANAGER category)
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'category': category,
      'comment': comment,
      'locator': locator,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      category: pulumi.decodeInput(map['category'], pulumi.decodeString),
      comment: pulumi.decodeInput(map['comment'], pulumi.decodeString),
      locator: pulumi.decodeInput(map['locator'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
