// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DistributionTenantManagedCertificateRequest({
  /// Certificate transparency logging preference. Valid values: `enabled`, `disabled`.
  final pulumi.Input<String?>? certificateTransparencyLoggingPreference,

  /// Primary domain name for the certificate.
  final pulumi.Input<String?>? primaryDomainName,

  /// Host for validation token. Valid values: `cloudfront`, `self-hosted`.
  final pulumi.Input<String?>? validationTokenHost,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateTransparencyLoggingPreference':
          ?certificateTransparencyLoggingPreference,
      'primaryDomainName': ?primaryDomainName,
      'validationTokenHost': ?validationTokenHost,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateTransparencyLoggingPreference: pulumi.decodeOptionalInput(
        map['certificateTransparencyLoggingPreference'],
        pulumi.decodeString,
      ),
      primaryDomainName: pulumi.decodeOptionalInput(
        map['primaryDomainName'],
        pulumi.decodeString,
      ),
      validationTokenHost: pulumi.decodeOptionalInput(
        map['validationTokenHost'],
        pulumi.decodeString,
      ),
    );
  }
}
