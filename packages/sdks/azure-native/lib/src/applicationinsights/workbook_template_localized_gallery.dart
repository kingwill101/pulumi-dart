// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workbook_template_gallery.dart';

/// Localized template data and gallery information.
class const WorkbookTemplateLocalizedGallery({
  /// Workbook galleries supported by the template.
  final pulumi.Input<List<WorkbookTemplateGallery>?>? galleries,

  /// Valid JSON object containing workbook template payload.
  final pulumi.Input<dynamic>? templateData,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'galleries':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkbookTemplateGallery>,
            List<Map<String, dynamic>>
          >(
            galleries,
            (value) =>
                pulumi.Input.encodeList<
                  WorkbookTemplateGallery,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'templateData': ?templateData,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      galleries: pulumi.decodeOptionalInput(
        map['galleries'],
        (value) =>
            pulumi.decodeObjectList(value, WorkbookTemplateGallery.fromMap),
      ),
      templateData: pulumi.decodeOptionalInput(
        map['templateData'],
        (value) => value,
      ),
    );
  }
}
