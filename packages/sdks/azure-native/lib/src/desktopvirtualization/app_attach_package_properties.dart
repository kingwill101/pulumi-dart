// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_attach_package_info_properties.dart';

/// Schema for App Attach Package properties.
class const AppAttachPackageProperties({
  /// Parameter indicating how the health check should behave if this package fails staging
  final pulumi.Input<dynamic>? failHealthCheckOnStagingFailure,

  /// List of Hostpool resource Ids.
  final pulumi.Input<List<String>?>? hostPoolReferences,

  /// Detailed properties for App Attach Package
  final pulumi.Input<AppAttachPackageInfoProperties?>? image,

  /// URL path to certificate name located in keyVault
  final pulumi.Input<String?>? keyVaultURL,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failHealthCheckOnStagingFailure': ?failHealthCheckOnStagingFailure,
      'hostPoolReferences': ?hostPoolReferences,
      'image':
          ?pulumi.Input.mapOptionalInputValue<
            AppAttachPackageInfoProperties,
            Map<String, dynamic>
          >(image, (value) => value.toMap()),
      'keyVaultURL': ?keyVaultURL,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failHealthCheckOnStagingFailure: pulumi.decodeOptionalInput(
        map['failHealthCheckOnStagingFailure'],
        (value) => value,
      ),
      hostPoolReferences: pulumi.decodeOptionalInput(
        map['hostPoolReferences'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      image: pulumi.decodeOptionalObjectInput(
        map['image'],
        AppAttachPackageInfoProperties.fromMap,
      ),
      keyVaultURL: pulumi.decodeOptionalInput(
        map['keyVaultURL'],
        pulumi.decodeString,
      ),
    );
  }
}
