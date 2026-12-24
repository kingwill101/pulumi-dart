// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metastore_federation_backend_metastore.dart';

/// {@template pulumi_dataproc_metastore_federation_metastore_federation_args_doc}
/// The set of arguments for MetastoreFederation.
/// {@endtemplate}
/// {@macro pulumi_dataproc_metastore_federation_metastore_federation_args_doc}
class const MetastoreFederationArgs({
  /// A map from BackendMetastore rank to BackendMetastores from which the federation service serves metadata at query time. The map key represents the order in which BackendMetastores should be evaluated to resolve database names at query time and should be greater than or equal to zero. A BackendMetastore with a lower number will be evaluated before a BackendMetastore with a higher number.
  /// Structure is documented below.
  required final pulumi.Input<List<MetastoreFederationBackendMetastore>>
  backendMetastores,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Whether Terraform will be prevented from destroying the federation. Defaults to false.
  /// When the field is set to true in Terraform state, a `pulumi up`
  /// or `terraform destroy` that would delete the federation will fail.
  final pulumi.Input<bool?>? deletionProtection,

  /// The ID of the metastore federation. The id must contain only letters (a-z, A-Z), numbers (0-9), underscores (_),
  /// and hyphens (-). Cannot begin or end with underscore or hyphen. Must consist of between
  /// 3 and 63 characters.
  required final pulumi.Input<String> federationId,

  /// User-defined labels for the metastore federation.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The location where the metastore federation should reside.
  final pulumi.Input<String?>? location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// A map of resource manager tags.
  /// Resource manager tag keys and values have the same definition as resource manager tags.
  /// Keys must be in the format tagKeys/{tag_key_id}, and values are in the format tagValues/{tag_value_id}.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The Apache Hive metastore version of the federation. All backend metastore versions must be compatible with the federation version.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendMetastores':
          pulumi.Input.mapInputValue<
            List<MetastoreFederationBackendMetastore>,
            List<Map<String, dynamic>>
          >(
            backendMetastores,
            (value) =>
                pulumi.Input.encodeList<
                  MetastoreFederationBackendMetastore,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'deletionPolicy': ?deletionPolicy,
      'deletionProtection': ?deletionProtection,
      'federationId': federationId,
      'labels': ?labels,
      'location': ?location,
      'project': ?project,
      'tags': ?tags,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendMetastores: pulumi.decodeInput(
        map['backendMetastores'],
        (value) => pulumi.decodeObjectList(
          value,
          MetastoreFederationBackendMetastore.fromMap,
        ),
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      deletionProtection: pulumi.decodeOptionalInput(
        map['deletionProtection'],
        pulumi.decodeBool,
      ),
      federationId: pulumi.decodeInput(
        map['federationId'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
