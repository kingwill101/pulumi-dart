// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering LicenseGrant resources.
class const LicenseGrantState({
  /// A list of the allowed operations for the grant. This is a subset of the allowed operations on the license.
  final pulumi.Input<List<String>?>? allowedOperations,

  /// The grant ARN.
  final pulumi.Input<String?>? arn,

  /// The home region for the license.
  final pulumi.Input<String?>? homeRegion,

  /// The ARN of the license to grant.
  final pulumi.Input<String?>? licenseArn,

  /// The Name of the grant.
  final pulumi.Input<String?>? name,

  /// The parent ARN.
  final pulumi.Input<String?>? parentArn,

  /// The target account for the grant in the form of the ARN for an account principal of the root user.
  final pulumi.Input<String?>? principal,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The grant status.
  final pulumi.Input<String?>? status,

  /// The grant version.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedOperations': ?allowedOperations,
      'arn': ?arn,
      'homeRegion': ?homeRegion,
      'licenseArn': ?licenseArn,
      'name': ?name,
      'parentArn': ?parentArn,
      'principal': ?principal,
      'region': ?region,
      'status': ?status,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedOperations: pulumi.decodeOptionalInput(
        map['allowedOperations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      homeRegion: pulumi.decodeOptionalInput(
        map['homeRegion'],
        pulumi.decodeString,
      ),
      licenseArn: pulumi.decodeOptionalInput(
        map['licenseArn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parentArn: pulumi.decodeOptionalInput(
        map['parentArn'],
        pulumi.decodeString,
      ),
      principal: pulumi.decodeOptionalInput(
        map['principal'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
