// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A certificate managed by App Engine.
class const ManagedCertificateResponseAppengineV1alpha({
  /// Time at which the certificate was last renewed. The renewal process is fully managed. Certificate renewal will automatically occur before the certificate expires. Renewal errors can be tracked via ManagementStatus.
  required final pulumi.Input<String> lastRenewalTime,

  /// Status of certificate management. Refers to the most recent certificate acquisition or renewal attempt.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastRenewalTime': lastRenewalTime,
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastRenewalTime: pulumi.decodeInput(
        map['lastRenewalTime'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
