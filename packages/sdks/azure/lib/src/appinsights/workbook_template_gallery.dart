// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkbookTemplateGallery({
  /// Category for the gallery.
  required final pulumi.Input<String> category,

  /// Name of the workbook template in the gallery.
  required final pulumi.Input<String> name,

  /// Order of the template within the gallery. Defaults to `0`.
  final pulumi.Input<int?>? order,

  /// Azure resource type supported by the gallery. Defaults to `Azure Monitor`.
  final pulumi.Input<String?>? resourceType,

  /// Type of workbook supported by the workbook template. Defaults to `workbook`.
  ///
  /// &gt; **Note:** See [documentation](https://docs.microsoft.com/en-us/azure/azure-monitor/visualize/workbooks-automate#galleries) for more information of `resourceType` and `type`.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'category': category,
      'name': name,
      'order': ?order,
      'resourceType': ?resourceType,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      category: pulumi.decodeInput(map['category'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      order: pulumi.decodeOptionalInput(map['order'], pulumi.decodeInt),
      resourceType: pulumi.decodeOptionalInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
