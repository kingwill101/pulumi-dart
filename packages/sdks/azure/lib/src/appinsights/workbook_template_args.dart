// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workbook_template_gallery.dart';

/// {@template pulumi_appinsights_workbook_template_workbook_template_args_doc}
/// The set of arguments for WorkbookTemplate.
/// {@endtemplate}
/// {@macro pulumi_appinsights_workbook_template_workbook_template_args_doc}
class const WorkbookTemplateArgs({
  /// Information about the author of the workbook template.
  final pulumi.Input<String?>? author,

  /// A `galleries` block as defined below.
  required final pulumi.Input<List<WorkbookTemplateGallery>> galleries,

  /// Key value pairs of localized gallery. Each key is the locale code of languages supported by the Azure portal.
  final pulumi.Input<String?>? localized,

  /// Specifies the Azure Region where the Application Insights Workbook Template should exist. Changing this forces a new Application Insights Workbook Template to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name which should be used for this Application Insights Workbook Template. Changing this forces a new Application Insights Workbook Template to be created.
  final pulumi.Input<String?>? name,

  /// Priority of the template. Determines which template to open when a workbook gallery is opened in viewer mode. Defaults to `0`.
  final pulumi.Input<int?>? priority,

  /// Specifies the name of the Resource Group where the Application Insights Workbook Template should exist. Changing this forces a new Application Insights Workbook Template to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A mapping of tags which should be assigned to the Application Insights Workbook Template.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Valid JSON object containing workbook template payload.
  required final pulumi.Input<String> templateData,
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
      'localized': ?localized,
      'location': ?location,
      'name': ?name,
      'priority': ?priority,
      'resourceGroupName': resourceGroupName,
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
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      templateData: pulumi.decodeInput(
        map['templateData'],
        pulumi.decodeString,
      ),
    );
  }
}
