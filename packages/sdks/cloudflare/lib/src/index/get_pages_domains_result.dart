// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_pages_domains_result_validation_data.dart';
import 'get_pages_domains_result_verification_data.dart';

class const GetPagesDomainsResult({
  /// Available values: "google", "letsEncrypt".
  required final pulumi.Input<String> certificateAuthority,
  required final pulumi.Input<String> createdOn,
  required final pulumi.Input<String> domainId,
  required final pulumi.Input<String> id,

  /// Fully qualified domain name for the Pages project, such as `example.com`.
  required final pulumi.Input<String> name,

  /// Available values: "initializing", "pending", "active", "deactivated", "blocked", "error".
  required final pulumi.Input<String> status,
  required final pulumi.Input<GetPagesDomainsResultValidationData>
  validationData,
  required final pulumi.Input<GetPagesDomainsResultVerificationData>
  verificationData,
  required final pulumi.Input<String> zoneTag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateAuthority': certificateAuthority,
      'createdOn': createdOn,
      'domainId': domainId,
      'id': id,
      'name': name,
      'status': status,
      'validationData':
          pulumi.Input.mapInputValue<
            GetPagesDomainsResultValidationData,
            Map<String, dynamic>
          >(validationData, (value) => value.toMap()),
      'verificationData':
          pulumi.Input.mapInputValue<
            GetPagesDomainsResultVerificationData,
            Map<String, dynamic>
          >(verificationData, (value) => value.toMap()),
      'zoneTag': zoneTag,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateAuthority: pulumi.decodeInput(
        map['certificateAuthority'],
        pulumi.decodeString,
      ),
      createdOn: pulumi.decodeInput(map['createdOn'], pulumi.decodeString),
      domainId: pulumi.decodeInput(map['domainId'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      validationData: pulumi.decodeObjectInput(
        map['validationData'],
        GetPagesDomainsResultValidationData.fromMap,
      ),
      verificationData: pulumi.decodeObjectInput(
        map['verificationData'],
        GetPagesDomainsResultVerificationData.fromMap,
      ),
      zoneTag: pulumi.decodeInput(map['zoneTag'], pulumi.decodeString),
    );
  }
}
