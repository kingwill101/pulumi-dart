// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_licensemanager_license_grant_license_grant_args_doc}
/// The set of arguments for LicenseGrant.
/// {@endtemplate}
/// {@macro pulumi_licensemanager_license_grant_license_grant_args_doc}
class const LicenseGrantArgs({
  /// A list of the allowed operations for the grant. This is a subset of the allowed operations on the license.
  required final pulumi.Input<List<String>> allowedOperations,

  /// The ARN of the license to grant.
  required final pulumi.Input<String> licenseArn,

  /// The Name of the grant.
  final pulumi.Input<String?>? name,

  /// The target account for the grant in the form of the ARN for an account principal of the root user.
  required final pulumi.Input<String> principal,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedOperations': allowedOperations,
      'licenseArn': licenseArn,
      'name': ?name,
      'principal': principal,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedOperations: pulumi.decodeInput(
        map['allowedOperations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      licenseArn: pulumi.decodeInput(map['licenseArn'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      principal: pulumi.decodeInput(map['principal'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
