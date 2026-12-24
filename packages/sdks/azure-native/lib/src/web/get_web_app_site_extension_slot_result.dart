// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getWebAppSiteExtensionSlot.
class const GetWebAppSiteExtensionSlotResult({
  /// List of authors.
  final List<String>? authors,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Site Extension comment.
  final String? comment,

  /// Detailed description.
  final String? description,

  /// Count of downloads.
  final int? downloadCount,

  /// Site extension ID.
  final String? extensionId,

  /// Site extension type.
  final String? extensionType,

  /// Extension URL.
  final String? extensionUrl,

  /// Feed URL.
  final String? feedUrl,

  /// Icon URL.
  final String? iconUrl,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Installed timestamp.
  final String? installedDateTime,

  /// Installer command line parameters.
  final String? installerCommandLineParams,

  /// Kind of resource.
  final String? kind,

  /// License URL.
  final String? licenseUrl,

  /// &lt;code&gt;true&lt;/code&gt; if the local version is the latest version; &lt;code&gt;false&lt;/code&gt; otherwise.
  final bool? localIsLatestVersion,

  /// Local path.
  final String? localPath,

  /// The name of the resource
  final String? name,

  /// Project URL.
  final String? projectUrl,

  /// Provisioning state.
  final String? provisioningState,

  /// Published timestamp.
  final String? publishedDateTime,

  /// Summary description.
  final String? summary,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,
  final String? title,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Version information.
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authors': ?authors,
      'azureApiVersion': ?azureApiVersion,
      'comment': ?comment,
      'description': ?description,
      'downloadCount': ?downloadCount,
      'extensionId': ?extensionId,
      'extensionType': ?extensionType,
      'extensionUrl': ?extensionUrl,
      'feedUrl': ?feedUrl,
      'iconUrl': ?iconUrl,
      'id': ?id,
      'installedDateTime': ?installedDateTime,
      'installerCommandLineParams': ?installerCommandLineParams,
      'kind': ?kind,
      'licenseUrl': ?licenseUrl,
      'localIsLatestVersion': ?localIsLatestVersion,
      'localPath': ?localPath,
      'name': ?name,
      'projectUrl': ?projectUrl,
      'provisioningState': ?provisioningState,
      'publishedDateTime': ?publishedDateTime,
      'summary': ?summary,
      'systemData': ?systemData?.toMap(),
      'title': ?title,
      'type': ?type,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authors: pulumi.decodeOptional(
        map['authors'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      comment: pulumi.decodeOptional(map['comment'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      downloadCount: pulumi.decodeOptional(
        map['downloadCount'],
        pulumi.decodeInt,
      ),
      extensionId: pulumi.decodeOptional(
        map['extensionId'],
        pulumi.decodeString,
      ),
      extensionType: pulumi.decodeOptional(
        map['extensionType'],
        pulumi.decodeString,
      ),
      extensionUrl: pulumi.decodeOptional(
        map['extensionUrl'],
        pulumi.decodeString,
      ),
      feedUrl: pulumi.decodeOptional(map['feedUrl'], pulumi.decodeString),
      iconUrl: pulumi.decodeOptional(map['iconUrl'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      installedDateTime: pulumi.decodeOptional(
        map['installedDateTime'],
        pulumi.decodeString,
      ),
      installerCommandLineParams: pulumi.decodeOptional(
        map['installerCommandLineParams'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      licenseUrl: pulumi.decodeOptional(map['licenseUrl'], pulumi.decodeString),
      localIsLatestVersion: pulumi.decodeOptional(
        map['localIsLatestVersion'],
        pulumi.decodeBool,
      ),
      localPath: pulumi.decodeOptional(map['localPath'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      projectUrl: pulumi.decodeOptional(map['projectUrl'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publishedDateTime: pulumi.decodeOptional(
        map['publishedDateTime'],
        pulumi.decodeString,
      ),
      summary: pulumi.decodeOptional(map['summary'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      title: pulumi.decodeOptional(map['title'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
