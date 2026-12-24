// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_parametermanager_regional_parameter_version_regional_parameter_version_args_doc}
/// The set of arguments for RegionalParameterVersion.
/// {@endtemplate}
/// {@macro pulumi_parametermanager_regional_parameter_version_regional_parameter_version_args_doc}
class const RegionalParameterVersionArgs({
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

  /// Parameter Manager Regional Parameter resource.
  required final pulumi.Input<String> parameter,

  /// The Regional Parameter data.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  required final pulumi.Input<String> parameterData,

  /// Version ID of the Regional Parameter Version Resource. This must be unique within the Regional Parameter.
  required final pulumi.Input<String> parameterVersionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataCrc32c': ?dataCrc32c,
      'deletionPolicy': ?deletionPolicy,
      'disabled': ?disabled,
      'parameter': parameter,
      'parameterData': parameterData,
      'parameterVersionId': parameterVersionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataCrc32c: pulumi.decodeOptionalInput(
        map['dataCrc32c'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      disabled: pulumi.decodeOptionalInput(map['disabled'], pulumi.decodeBool),
      parameter: pulumi.decodeInput(map['parameter'], pulumi.decodeString),
      parameterData: pulumi.decodeInput(
        map['parameterData'],
        pulumi.decodeString,
      ),
      parameterVersionId: pulumi.decodeInput(
        map['parameterVersionId'],
        pulumi.decodeString,
      ),
    );
  }
}
