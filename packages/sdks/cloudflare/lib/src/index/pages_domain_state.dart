// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pages_domain_validation_data.dart';
import 'pages_domain_verification_data.dart';

/// Input properties used for looking up and filtering PagesDomain resources.
class const PagesDomainState({
  /// Identifier.
  final pulumi.Input<String?>? accountId,

  /// Available values: "google", "letsEncrypt".
  final pulumi.Input<String?>? certificateAuthority,
  final pulumi.Input<String?>? createdOn,
  final pulumi.Input<String?>? domainId,

  /// Fully qualified domain name for the Pages project, such as `example.com`.
  final pulumi.Input<String?>? name,

  /// Name of the Pages project. Must begin with a lowercase letter or digit and contain only lowercase letters, digits, and hyphens.
  final pulumi.Input<String?>? projectName,

  /// Available values: "initializing", "pending", "active", "deactivated", "blocked", "error".
  final pulumi.Input<String?>? status,
  final pulumi.Input<PagesDomainValidationData?>? validationData,
  final pulumi.Input<PagesDomainVerificationData?>? verificationData,
  final pulumi.Input<String?>? zoneTag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'certificateAuthority': ?certificateAuthority,
      'createdOn': ?createdOn,
      'domainId': ?domainId,
      'name': ?name,
      'projectName': ?projectName,
      'status': ?status,
      'validationData':
          ?pulumi.Input.mapOptionalInputValue<
            PagesDomainValidationData,
            Map<String, dynamic>
          >(validationData, (value) => value.toMap()),
      'verificationData':
          ?pulumi.Input.mapOptionalInputValue<
            PagesDomainVerificationData,
            Map<String, dynamic>
          >(verificationData, (value) => value.toMap()),
      'zoneTag': ?zoneTag,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      certificateAuthority: pulumi.decodeOptionalInput(
        map['certificateAuthority'],
        pulumi.decodeString,
      ),
      createdOn: pulumi.decodeOptionalInput(
        map['createdOn'],
        pulumi.decodeString,
      ),
      domainId: pulumi.decodeOptionalInput(
        map['domainId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      projectName: pulumi.decodeOptionalInput(
        map['projectName'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      validationData: pulumi.decodeOptionalObjectInput(
        map['validationData'],
        PagesDomainValidationData.fromMap,
      ),
      verificationData: pulumi.decodeOptionalObjectInput(
        map['verificationData'],
        PagesDomainVerificationData.fromMap,
      ),
      zoneTag: pulumi.decodeOptionalInput(map['zoneTag'], pulumi.decodeString),
    );
  }
}
