// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering RegionalParameterVersion resources.
class const RegionalParameterVersionState({
  /// The time at which the Regional Parameter Version was created.
  final pulumi.Input<String?>? createTime,

  /// The integrity checksum of the payload. If provided, the server will verify that the checksum matches the payload. If not provided, the server will generate the checksum.
  final pulumi.Input<String?>? dataCrc32c,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The current state of Regional Parameter Version. This field is only applicable for updating Regional Parameter Version.
  final pulumi.Input<bool?>? disabled,

  /// The resource name of the Cloud KMS CryptoKeyVersion used to decrypt regional parameter version payload. Format
  /// `projects/{{project}}/locations/{{location}}/keyRings/{{key_ring}}/cryptoKeys/{{crypto_key}}/cryptoKeyVersions/{{crypto_key_version}}`
  final pulumi.Input<String?>? kmsKeyVersion,

  /// Location of Parameter Manager Regional parameter resource.
  final pulumi.Input<String?>? location,

  /// The resource name of the Regional Parameter Version. Format:
  /// `projects/{{project}}/locations/{{location}}/parameters/{{parameter_id}}/versions/{{parameter_version_id}}`
  final pulumi.Input<String?>? name,

  /// Parameter Manager Regional Parameter resource.
  final pulumi.Input<String?>? parameter,

  /// The Regional Parameter data.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  final pulumi.Input<String?>? parameterData,

  /// Version ID of the Regional Parameter Version Resource. This must be unique within the Regional Parameter.
  final pulumi.Input<String?>? parameterVersionId,

  /// The time at which the Regional Parameter Version was updated.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'dataCrc32c': ?dataCrc32c,
      'deletionPolicy': ?deletionPolicy,
      'disabled': ?disabled,
      'kmsKeyVersion': ?kmsKeyVersion,
      'location': ?location,
      'name': ?name,
      'parameter': ?parameter,
      'parameterData': ?parameterData,
      'parameterVersionId': ?parameterVersionId,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      dataCrc32c: pulumi.decodeOptionalInput(
        map['dataCrc32c'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      disabled: pulumi.decodeOptionalInput(map['disabled'], pulumi.decodeBool),
      kmsKeyVersion: pulumi.decodeOptionalInput(
        map['kmsKeyVersion'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parameter: pulumi.decodeOptionalInput(
        map['parameter'],
        pulumi.decodeString,
      ),
      parameterData: pulumi.decodeOptionalInput(
        map['parameterData'],
        pulumi.decodeString,
      ),
      parameterVersionId: pulumi.decodeOptionalInput(
        map['parameterVersionId'],
        pulumi.decodeString,
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
