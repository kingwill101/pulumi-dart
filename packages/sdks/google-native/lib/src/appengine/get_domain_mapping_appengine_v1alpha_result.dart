// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_record_response_appengine_v1alpha.dart';
import 'ssl_settings_response_appengine_v1alpha.dart';

/// Result data returned by getDomainMapping.
class const GetDomainMappingAppengineV1alphaResult({
  /// Full path to the DomainMapping resource in the API. Example: apps/myapp/domainMapping/example.com.
  final String? name,

  /// The resource records required to configure this domain mapping. These records must be added to the domain's DNS configuration in order to serve the application via this domain mapping.
  final List<ResourceRecordResponseAppengineV1alpha>? resourceRecords,

  /// SSL configuration for this domain. If unconfigured, this domain will not serve with SSL.
  final SslSettingsResponseAppengineV1alpha? sslSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'resourceRecords': ?switch (resourceRecords) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ResourceRecordResponseAppengineV1alpha,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'sslSettings': ?sslSettings?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceRecords: pulumi.decodeOptional(
        map['resourceRecords'],
        (value) => pulumi.decodeObjectList(
          value,
          ResourceRecordResponseAppengineV1alpha.fromMap,
        ),
      ),
      sslSettings: pulumi.decodeNullableObject(
        map['sslSettings'],
        SslSettingsResponseAppengineV1alpha.fromMap,
      ),
    );
  }
}
