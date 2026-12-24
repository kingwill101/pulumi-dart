// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_identity_info.dart';

/// Container extended information
class const GenericContainerExtendedInfo({
  /// Container identity information
  final pulumi.Input<ContainerIdentityInfo?>? containerIdentityInfo,

  /// Public key of container cert
  final pulumi.Input<String?>? rawCertData,

  /// Azure Backup Service Endpoints for the container
  final pulumi.Input<Map<String, String>?>? serviceEndpoints,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerIdentityInfo':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerIdentityInfo,
            Map<String, dynamic>
          >(containerIdentityInfo, (value) => value.toMap()),
      'rawCertData': ?rawCertData,
      'serviceEndpoints': ?serviceEndpoints,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerIdentityInfo: pulumi.decodeOptionalObjectInput(
        map['containerIdentityInfo'],
        ContainerIdentityInfo.fromMap,
      ),
      rawCertData: pulumi.decodeOptionalInput(
        map['rawCertData'],
        pulumi.decodeString,
      ),
      serviceEndpoints: pulumi.decodeOptionalInput(
        map['serviceEndpoints'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
