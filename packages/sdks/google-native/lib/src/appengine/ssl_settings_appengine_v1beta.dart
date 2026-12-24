// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ssl_settings_ssl_management_type_appengine_v1beta.dart';

/// SSL configuration for a DomainMapping resource.
class const SslSettingsAppengineV1beta({
  /// ID of the AuthorizedCertificate resource configuring SSL for the application. Clearing this field will remove SSL support.By default, a managed certificate is automatically created for every domain mapping. To omit SSL support or to configure SSL manually, specify SslManagementType.MANUAL on a CREATE or UPDATE request. You must be authorized to administer the AuthorizedCertificate resource to manually map it to a DomainMapping resource. Example: 12345.
  final pulumi.Input<String?>? certificateId,

  /// SSL management type for this domain. If AUTOMATIC, a managed certificate is automatically provisioned. If MANUAL, certificate_id must be manually specified in order to configure SSL for this domain.
  final pulumi.Input<SslSettingsSslManagementTypeAppengineV1beta?>?
  sslManagementType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateId': ?certificateId,
      'sslManagementType':
          ?pulumi.Input.mapOptionalInputValue<
            SslSettingsSslManagementTypeAppengineV1beta,
            String
          >(sslManagementType, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateId: pulumi.decodeOptionalInput(
        map['certificateId'],
        pulumi.decodeString,
      ),
      sslManagementType: pulumi.decodeEnumOptionalInput(
        map['sslManagementType'],
        SslSettingsSslManagementTypeAppengineV1beta.fromValue,
      ),
    );
  }
}
