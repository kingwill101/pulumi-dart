// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_discoveryengine_target_site_target_site_args_doc}
/// The set of arguments for TargetSite.
/// {@endtemplate}
/// {@macro pulumi_discoveryengine_target_site_target_site_args_doc}
class const TargetSiteArgs({
  /// The unique id of the data store.
  required final pulumi.Input<String> dataStoreId,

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

  /// The geographic location where the data store should reside. The value can
  /// only be one of "global", "us" and "eu".
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The user provided URI pattern from which the `generatedUriPattern` is
  /// generated.
  required final pulumi.Input<String> providedUriPattern,

  /// The possible target site types.
  /// Possible values are: `INCLUDE`, `EXCLUDE`.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataStoreId': dataStoreId,
      'deletionPolicy': ?deletionPolicy,
      'exactMatch': ?exactMatch,
      'location': location,
      'project': ?project,
      'providedUriPattern': providedUriPattern,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataStoreId: pulumi.decodeInput(map['dataStoreId'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      exactMatch: pulumi.decodeOptionalInput(
        map['exactMatch'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      providedUriPattern: pulumi.decodeInput(
        map['providedUriPattern'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
