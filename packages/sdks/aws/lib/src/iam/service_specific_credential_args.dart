// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iam_service_specific_credential_service_specific_credential_args_doc}
/// The set of arguments for ServiceSpecificCredential.
/// {@endtemplate}
/// {@macro pulumi_iam_service_specific_credential_service_specific_credential_args_doc}
class const ServiceSpecificCredentialArgs({
  /// The number of days until the service specific credential expires. This field is only valid for Bedrock API keys and must be between 1 and 36600 (approximately 100 years). When not specified, the credential will not expire.
  final pulumi.Input<int?>? credentialAgeDays,

  /// The name of the AWS service that is to be associated with the credentials. The service you specify here is the only service that can be accessed using these credentials. Supported services are `codecommit.amazonaws.com`, `bedrock.amazonaws.com`, and `cassandra.amazonaws.com`.
  required final pulumi.Input<String> serviceName,

  /// The status to be assigned to the service-specific credential. Valid values are `Active`, `Inactive`, and `Expired`. Default value is `Active`. Note that `Expired` is only used for read operations and cannot be set manually.
  final pulumi.Input<String?>? status,

  /// The name of the IAM user that is to be associated with the credentials. The new service-specific credentials have the same permissions as the associated user except that they can be used only to access the specified service.
  required final pulumi.Input<String> userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'credentialAgeDays': ?credentialAgeDays,
      'serviceName': serviceName,
      'status': ?status,
      'userName': userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      credentialAgeDays: pulumi.decodeOptionalInput(
        map['credentialAgeDays'],
        pulumi.decodeInt,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      userName: pulumi.decodeInput(map['userName'], pulumi.decodeString),
    );
  }
}
