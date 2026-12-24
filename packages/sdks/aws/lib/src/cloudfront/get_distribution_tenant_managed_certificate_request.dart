// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDistributionTenantManagedCertificateRequest({
  required final pulumi.Input<String> certificateTransparencyLoggingPreference,
  required final pulumi.Input<String> primaryDomainName,
  required final pulumi.Input<String> validationTokenHost,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateTransparencyLoggingPreference':
          certificateTransparencyLoggingPreference,
      'primaryDomainName': primaryDomainName,
      'validationTokenHost': validationTokenHost,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateTransparencyLoggingPreference: pulumi.decodeInput(
        map['certificateTransparencyLoggingPreference'],
        pulumi.decodeString,
      ),
      primaryDomainName: pulumi.decodeInput(
        map['primaryDomainName'],
        pulumi.decodeString,
      ),
      validationTokenHost: pulumi.decodeInput(
        map['validationTokenHost'],
        pulumi.decodeString,
      ),
    );
  }
}
