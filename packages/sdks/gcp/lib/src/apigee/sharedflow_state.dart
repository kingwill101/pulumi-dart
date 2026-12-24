// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sharedflow_meta_data.dart';

/// Input properties used for looking up and filtering Sharedflow resources.
class const SharedflowState({
  /// Path to the config zip bundle.
  final pulumi.Input<String?>? configBundle,

  /// (Optional) Whether Terraform will be prevented from destroying the resource. Defaults to "DELETE".
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  ///
  /// - - -
  final pulumi.Input<String?>? deletionPolicy,

  /// (Optional) Detect changes to local config bundle file or changes made outside of Terraform. MD5 hash of the data, encoded using base64. Hash is automatically computed without need for user input.
  final pulumi.Input<String?>? detectMd5hash,

  /// The id of the most recently created revision for this shared flow.
  final pulumi.Input<String?>? latestRevisionId,

  /// (Computed) Base 64 MD5 hash of the uploaded data. It is speculative as remote does not return hash of the bundle. Remote changes are detected using returned lastModified timestamp.
  final pulumi.Input<String?>? md5hash,

  /// Metadata describing the shared flow.
  /// Structure is documented below.
  final pulumi.Input<List<SharedflowMetaData>?>? metaDatas,

  /// The ID of the shared flow.
  final pulumi.Input<String?>? name,

  /// The Apigee Organization name associated with the Apigee instance.
  final pulumi.Input<String?>? orgId,

  /// A list of revisions of this shared flow.
  final pulumi.Input<List<String>?>? revisions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configBundle': ?configBundle,
      'deletionPolicy': ?deletionPolicy,
      'detectMd5hash': ?detectMd5hash,
      'latestRevisionId': ?latestRevisionId,
      'md5hash': ?md5hash,
      'metaDatas':
          ?pulumi.Input.mapOptionalInputValue<
            List<SharedflowMetaData>,
            List<Map<String, dynamic>>
          >(
            metaDatas,
            (value) =>
                pulumi.Input.encodeList<
                  SharedflowMetaData,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'orgId': ?orgId,
      'revisions': ?revisions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configBundle: pulumi.decodeOptionalInput(
        map['configBundle'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      detectMd5hash: pulumi.decodeOptionalInput(
        map['detectMd5hash'],
        pulumi.decodeString,
      ),
      latestRevisionId: pulumi.decodeOptionalInput(
        map['latestRevisionId'],
        pulumi.decodeString,
      ),
      md5hash: pulumi.decodeOptionalInput(map['md5hash'], pulumi.decodeString),
      metaDatas: pulumi.decodeOptionalInput(
        map['metaDatas'],
        (value) => pulumi.decodeObjectList(value, SharedflowMetaData.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      orgId: pulumi.decodeOptionalInput(map['orgId'], pulumi.decodeString),
      revisions: pulumi.decodeOptionalInput(
        map['revisions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
