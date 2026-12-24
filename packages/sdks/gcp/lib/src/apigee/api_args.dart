// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigee_api_api_args_doc}
/// The set of arguments for Api.
/// {@endtemplate}
/// {@macro pulumi_apigee_api_api_args_doc}
class const ApiArgs({
  /// Path to the config zip bundle.
  required final pulumi.Input<String> configBundle,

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

  /// User labels applied to this API proxy. Changing only the labels does not create a new revision.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The ID of the API proxy.
  final pulumi.Input<String?>? name,

  /// The Apigee Organization name associated with the Apigee instance.
  required final pulumi.Input<String> orgId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configBundle': configBundle,
      'deletionPolicy': ?deletionPolicy,
      'detectMd5hash': ?detectMd5hash,
      'labels': ?labels,
      'name': ?name,
      'orgId': orgId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configBundle: pulumi.decodeInput(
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
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      orgId: pulumi.decodeInput(map['orgId'], pulumi.decodeString),
    );
  }
}
