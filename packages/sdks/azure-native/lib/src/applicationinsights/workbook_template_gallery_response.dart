// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Gallery information for a workbook template.
class const WorkbookTemplateGalleryResponse({
  /// Category for the gallery.
  final pulumi.Input<String?>? category,

  /// Name of the workbook template in the gallery.
  final pulumi.Input<String?>? name,

  /// Order of the template within the gallery.
  final pulumi.Input<int?>? order,

  /// Azure resource type supported by the gallery.
  final pulumi.Input<String?>? resourceType,

  /// Type of workbook supported by the workbook template.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'category': ?category,
      'name': ?name,
      'order': ?order,
      'resourceType': ?resourceType,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      category: pulumi.decodeOptionalInput(
        map['category'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      order: pulumi.decodeOptionalInput(map['order'], pulumi.decodeInt),
      resourceType: pulumi.decodeOptionalInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
