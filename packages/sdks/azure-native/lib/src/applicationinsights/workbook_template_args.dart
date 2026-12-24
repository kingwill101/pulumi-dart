// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workbook_template_gallery.dart';
import 'workbook_template_localized_gallery.dart';

/// {@template pulumi_applicationinsights_workbook_template_args_doc}
/// The set of arguments for WorkbookTemplate.
/// {@endtemplate}
/// {@macro pulumi_applicationinsights_workbook_template_args_doc}
class const WorkbookTemplateArgs({
  /// Information about the author of the workbook template.
  final pulumi.Input<String?>? author,

  /// Workbook galleries supported by the template.
  required final pulumi.Input<List<WorkbookTemplateGallery>> galleries,

  /// Key value pair of localized gallery. Each key is the locale code of languages supported by the Azure portal.
  final pulumi.Input<Map<String, List<WorkbookTemplateLocalizedGallery>>?>?
  localized,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Priority of the template. Determines which template to open when a workbook gallery is opened in viewer mode.
  final pulumi.Input<int?>? priority,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Application Insights component resource.
  final pulumi.Input<String?>? resourceName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Valid JSON object containing workbook template payload.
  required final pulumi.Input<dynamic> templateData,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'author': ?author,
      'galleries':
          pulumi.Input.mapInputValue<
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
      'localized':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, List<WorkbookTemplateLocalizedGallery>>,
            Map<String, List<Map<String, dynamic>>>
          >(
            localized,
            (value) =>
                pulumi.Input.encodeMapValues<
                  List<WorkbookTemplateLocalizedGallery>,
                  List<Map<String, dynamic>>
                >(
                  value,
                  (value) =>
                      pulumi.Input.encodeList<
                        WorkbookTemplateLocalizedGallery,
                        Map<String, dynamic>
                      >(value, (value) => value.toMap()),
                ),
          ),
      'location': ?location,
      'priority': ?priority,
      'resourceGroupName': resourceGroupName,
      'resourceName': ?resourceName,
      'tags': ?tags,
      'templateData': templateData,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      author: pulumi.decodeOptionalInput(map['author'], pulumi.decodeString),
      galleries: pulumi.decodeInput(
        map['galleries'],
        (value) =>
            pulumi.decodeObjectList(value, WorkbookTemplateGallery.fromMap),
      ),
      localized: pulumi.decodeOptionalInput(
        map['localized'],
        (value) => pulumi.decodeMap(
          value,
          (value) => pulumi.decodeObjectList(
            value,
            WorkbookTemplateLocalizedGallery.fromMap,
          ),
        ),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeOptionalInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      templateData: pulumi.decodeInput(map['templateData'], (value) => value),
    );
  }
}
