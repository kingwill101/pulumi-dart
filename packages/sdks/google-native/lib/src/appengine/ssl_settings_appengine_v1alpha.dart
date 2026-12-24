// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// SSL configuration for a DomainMapping resource.
class const SslSettingsAppengineV1alpha({
  /// ID of the AuthorizedCertificate resource configuring SSL for the application. Clearing this field will remove SSL support.By default, a managed certificate is automatically created for every domain mapping. To omit SSL support or to configure SSL manually, specify no_managed_certificate on a CREATE or UPDATE request. You must be authorized to administer the AuthorizedCertificate resource to manually map it to a DomainMapping resource. Example: 12345.
  final pulumi.Input<String?>? certificateId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'certificateId': ?certificateId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateId: pulumi.decodeOptionalInput(
        map['certificateId'],
        pulumi.decodeString,
      ),
    );
  }
}
