// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';
import 'workbook_template_gallery_response.dart';
import 'workbook_template_localized_gallery_response.dart';

/// Result data returned by getWorkbookTemplate.
class const GetWorkbookTemplateResult({
  /// Information about the author of the workbook template.
  final String? author,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Workbook galleries supported by the template.
  final List<WorkbookTemplateGalleryResponse>? galleries,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Key value pair of localized gallery. Each key is the locale code of languages supported by the Azure portal.
  final Map<String, List<WorkbookTemplateLocalizedGalleryResponse>>? localized,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// Priority of the template. Determines which template to open when a workbook gallery is opened in viewer mode.
  final int? priority,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Valid JSON object containing workbook template payload.
  final dynamic templateData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'author': ?author,
      'azureApiVersion': ?azureApiVersion,
      'galleries': ?switch (galleries) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            WorkbookTemplateGalleryResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'localized': ?switch (localized) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeMapValues<
            List<WorkbookTemplateLocalizedGalleryResponse>,
            List<Map<String, dynamic>>
          >(
            guardedValue,
            (value) =>
                pulumi.Input.encodeList<
                  WorkbookTemplateLocalizedGalleryResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      },
      'location': ?location,
      'name': ?name,
      'priority': ?priority,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'templateData': ?templateData,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      author: pulumi.decodeOptional(map['author'], pulumi.decodeString),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      galleries: pulumi.decodeOptional(
        map['galleries'],
        (value) => pulumi.decodeObjectList(
          value,
          WorkbookTemplateGalleryResponse.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      localized: pulumi.decodeOptional(
        map['localized'],
        (value) => pulumi.decodeMap(
          value,
          (value) => pulumi.decodeObjectList(
            value,
            WorkbookTemplateLocalizedGalleryResponse.fromMap,
          ),
        ),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      priority: pulumi.decodeOptional(map['priority'], pulumi.decodeInt),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      templateData: pulumi.decodeOptional(
        map['templateData'],
        (value) => value,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
