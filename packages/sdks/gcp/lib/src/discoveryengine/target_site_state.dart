// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'target_site_failure_reason.dart';
import 'target_site_site_verification_info.dart';

/// Input properties used for looking up and filtering TargetSite resources.
class const TargetSiteState({
  /// The unique id of the data store.
  final pulumi.Input<String?>? dataStoreId,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// If set to false, a uriPattern is generated to include all pages whose
  /// address contains the provided_uri_pattern. If set to true, an uriPattern
  /// is generated to try to be an exact match of the providedUriPattern or
  /// just the specific page if the providedUriPattern is a specific one.
  /// providedUriPattern is always normalized to generate the URI pattern to
  /// be used by the search engine.
  final pulumi.Input<bool?>? exactMatch,

  /// Site search indexing failure reasons.
  /// Structure is documented below.
  final pulumi.Input<List<TargetSiteFailureReason>?>? failureReasons,

  /// This is system-generated based on the `providedUriPattern`.
  final pulumi.Input<String?>? generatedUriPattern,

  /// The indexing status.
  final pulumi.Input<String?>? indexingStatus,

  /// The geographic location where the data store should reside. The value can
  /// only be one of "global", "us" and "eu".
  final pulumi.Input<String?>? location,

  /// The unique full resource name of the target site. Values are of the format
  /// `projects/{project}/locations/{location}/collections/{collection_id}/dataStores/{data_store_id}/siteSearchEngine/targetSites/{target_site_id}`.
  /// This field must be a UTF-8 encoded string with a length limit of 1024
  /// characters.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The user provided URI pattern from which the `generatedUriPattern` is
  /// generated.
  final pulumi.Input<String?>? providedUriPattern,

  /// Root domain of the `providedUriPattern`.
  final pulumi.Input<String?>? rootDomainUri,

  /// Site ownership and validity verification status.
  /// Structure is documented below.
  final pulumi.Input<List<TargetSiteSiteVerificationInfo>?>?
  siteVerificationInfos,

  /// The unique id of the target site.
  final pulumi.Input<String?>? targetSiteId,

  /// The possible target site types.
  /// Possible values are: `INCLUDE`, `EXCLUDE`.
  final pulumi.Input<String?>? type,

  /// The target site's last updated time.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataStoreId': ?dataStoreId,
      'deletionPolicy': ?deletionPolicy,
      'exactMatch': ?exactMatch,
      'failureReasons':
          ?pulumi.Input.mapOptionalInputValue<
            List<TargetSiteFailureReason>,
            List<Map<String, dynamic>>
          >(
            failureReasons,
            (value) =>
                pulumi.Input.encodeList<
                  TargetSiteFailureReason,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'generatedUriPattern': ?generatedUriPattern,
      'indexingStatus': ?indexingStatus,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'providedUriPattern': ?providedUriPattern,
      'rootDomainUri': ?rootDomainUri,
      'siteVerificationInfos':
          ?pulumi.Input.mapOptionalInputValue<
            List<TargetSiteSiteVerificationInfo>,
            List<Map<String, dynamic>>
          >(
            siteVerificationInfos,
            (value) =>
                pulumi.Input.encodeList<
                  TargetSiteSiteVerificationInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'targetSiteId': ?targetSiteId,
      'type': ?type,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataStoreId: pulumi.decodeOptionalInput(
        map['dataStoreId'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      exactMatch: pulumi.decodeOptionalInput(
        map['exactMatch'],
        pulumi.decodeBool,
      ),
      failureReasons: pulumi.decodeOptionalInput(
        map['failureReasons'],
        (value) =>
            pulumi.decodeObjectList(value, TargetSiteFailureReason.fromMap),
      ),
      generatedUriPattern: pulumi.decodeOptionalInput(
        map['generatedUriPattern'],
        pulumi.decodeString,
      ),
      indexingStatus: pulumi.decodeOptionalInput(
        map['indexingStatus'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      providedUriPattern: pulumi.decodeOptionalInput(
        map['providedUriPattern'],
        pulumi.decodeString,
      ),
      rootDomainUri: pulumi.decodeOptionalInput(
        map['rootDomainUri'],
        pulumi.decodeString,
      ),
      siteVerificationInfos: pulumi.decodeOptionalInput(
        map['siteVerificationInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          TargetSiteSiteVerificationInfo.fromMap,
        ),
      ),
      targetSiteId: pulumi.decodeOptionalInput(
        map['targetSiteId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
