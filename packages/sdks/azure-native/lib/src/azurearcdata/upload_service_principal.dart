// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Service principal for uploading billing, metrics and logs.
class const UploadServicePrincipal({
  /// Authority for the service principal. Example: https://login.microsoftonline.com/
  final pulumi.Input<String?>? authority,

  /// Client ID of the service principal for uploading data.
  final pulumi.Input<String?>? clientId,

  /// Secret of the service principal
  final pulumi.Input<String?>? clientSecret,

  /// Tenant ID of the service principal.
  final pulumi.Input<String?>? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authority': ?authority,
      'clientId': ?clientId,
      'clientSecret': ?clientSecret,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authority: pulumi.decodeOptionalInput(
        map['authority'],
        pulumi.decodeString,
      ),
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      clientSecret: pulumi.decodeOptionalInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
